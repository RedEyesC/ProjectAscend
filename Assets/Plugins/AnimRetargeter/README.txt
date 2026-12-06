BlackRail Generic 人物动画重定向工具

位置与入口
源码：Assets/Plugins/AnimRetargeter/Editor（仅编辑器程序集）
无需本地 package 注册。所有代码和 asmdef 位于 Editor 子文件夹，程序集仅包含 Editor 平台。
菜单：Tools > AnimRetargeter（直接打开工具）；配置在工具窗口内 Create。
版本：已在 Unity 2021.3.24f1c1 中编译与执行验证。

快速使用
1. 打开窗口，选择 Assets/RetargetedAnimations/CommonToAnbi.asset 示例配置。
2. 检查 Source / Target Model 与 Source Clips。可从源 FBX 添加全部正式动画，过滤 __preview__ 重复预览片段。
3. Auto Match Animated Bones 只填补尚未映射的源骨骼。双栏搜索并选中骨骼后 Map Selected；占用冲突必须先清除。
4. Mapping Details 可编辑路径、目标局部 Euler 旋转偏移以及 transferPosition（默认仅骨盆）。
5. 默认静止姿态作为参考。可指定源/目标参考 Clip 和时间以校准姿态；朝向差异可设源朝向校正。
6. Root Motion：Transfer 迁移根位移增量；InPlace 清除所选根的位移并扣除骨盆中的该位移；Disabled 不输出额外根位置曲线。位移按映射骨架高度自动缩放，可手动调整。
7. Auto Detect Hand/Foot Chains 自动建立两段肢体链。IK 三骨必须连续且已映射。Pole 是目标骨架路径，空值沿用 FK 弯曲方向。足锁参数按世界单位设置。
8. 选择预览 Clip，Create Preview。使用 Unity 原生 AnimationClipEditor / AvatarPreview：左键或中键平移，右键或 Alt+左键旋转，滚轮缩放，F 居中；原生时间轴支持播放、拖帧和调速。可切换目标重定向动画与源动画对照。预览一次烘焙至内存，播放与最终输出相同的动画，不写临时资产。修改配置后重新创建预览。
9. 设置 1–240 FPS、Linear/ClampedAuto/Constant 和 Assets 下的输出目录，Bake All Clips。支持取消，已完成的动画保留。文件自动取唯一名称，原始输入资源保持不变。

common → Anbi 示例
52 条映射，Root → Bip001，Hips → Bip001 Pelvis；排除 Anbi 独立导出 Root。
Mixamo 风格与 Bip 命名语义匹配，涵盖肩、上下肢、手指、脚趾。
源两节脊柱映射目标底部与顶部脊柱，额外中间脊柱保持目标静止局部姿态。
检测左右手脚四链，示例默认启用双脚 IK、关闭手 IK，避免给自由摆臂施加不必要的接触约束。
示例包含 Idle / RotateLeft90 / RunFwd / WalkFwd 的独立 .anim。

实现与适用边界
求解顺序：恢复静止 TRS → 采样源 Clip → 根运动 → 按层级的参考世界旋转补偿 FK / 骨盆位移 → IK / 足锁 → 目标局部曲线。
四元数在写曲线前归一化，并按相邻点积统一符号；FBX 时长尾数误差不会生成几乎重叠的末帧。
输出 Generic Transform 曲线，无需将特殊骨架改为 Humanoid。Humanoid muscle Clip 会被拒绝，需提供 Generic 版本。
Root Motion 在本工具中指骨骼根节点曲线；Animator.deltaPosition 的提取还取决于目标 Avatar/模型导入的根节点设置与 Animator.applyRootMotion。
未映射的扭转、裙摆、头发、武器与面部骨保持目标静止局部姿态并继承父节点；不生成物理、布料、武器约束或面部动画。
当前提供一对一 FK 映射、手臂/掌心参考姿态自动校准与 Two Bone IK。手臂按骨段方向校准，掌心按食指/中指/小指构成的平面校准，消除源/目标的前臂弯曲与手掌朝向差异。不是 UE 完整链插值或全身 IK；特殊姿态可关闭自动校准并手动指定参考姿态。
预览使用内存烘焙 Clip，足锁结果与输出一致；长片段首次创建预览需要烘焙时间，播放与跳转无需反复从零求解。Unity 2021.3 下对原生 AvatarPreview 的模型选择使用版本检查的反射桥接，交互与时间轴由 Unity 原生实现；URP 网格在人物同一轮渲染中绘制，以避免原生第二轮地面绘制产生穿透。
不复制源动画事件（目标组件与事件语义可能不同）、BlendShape 或自定义组件曲线。

验证
RetargetVerification.Run(profile, false) 可重复运行实际资源的集成检查。
本次 1256 项通过：52 映射、目标真实路径、四个片段时长/循环/有限曲线值、采样帧回放一致性、三种根模式、解析 IK 到达与骨长约束、重复映射拒绝；以及四个动作各五个时刻的左右手臂解剖方向与掌心朝向检查。
本次最终验证期间未捕获 Error / Assert / Exception。验证不代替动画师逐动作检查接触、穿插与足滑。

参考
操作说明书：基于Unity引擎的异构骨架角色动画自适应重定向方法及系统-操作说明书.docx（作为功能参考）
UE IK Rig Animation Retargeting：https://dev.epicgames.com/documentation/en-us/unreal-engine/ik-rig-animation-retargeting-in-unreal-engine
本地参考：C:/Project/120_Lib/retarget-pro-main/Assets/KINEMATION/RetargetPro
参考了组件空间参考旋转补偿、肢体 IK 及独立动画烘焙的设计；本工具独立实现，不依赖 KINEMATION 运行时或程序集。

双栏同步对照：预览工具栏选择“双栏同步对照”，左侧为目标重定向动画，右侧为源动画。共用播放/暂停、时间滑杆与速度控制，按秒同步循环；两侧镜头可分别平移、旋转、缩放。原生帧号按各自 Clip 的帧率显示，帧率不同时帧号可能不同，但播放时刻相同。


体型与特殊骨骼补偿（本轮新增）
体型补偿 / 手部避让：添加预设后，在 IK Chains 调整 Goal Mode、Goal Offset、Pole Offset、Clearance。TargetFK 从重定向后的 FK 末端出发，保留目标骨长；SourceMotion 延用源末端位移；Anchor 以目标骨骼为锚点，Goal Offset 是该骨骼局部偏移。非 Anchor 模式偏移在目标模型空间。Body Capsules 的骨骼端点会随角色运动；Radius 与 Clearance 为目标模型空间距离。避让只将 IK 末端目标推出身体代理胶囊，不是全网格碰撞检测，不保证肩部、肘部、衣物或裙摆无穿插。
特殊骨骼 / 武器与收纳姿态：选择目标专用参考动画、时间与路径过滤后捕获。捕获未映射的 Transform 骨骼，保存相对 Anchor Path 的位置和旋转，以及目标骨骼局部缩放。改变 Anchor Path 后重新捕获，可从参考帧重新计算相对挂载变换；直接修改 Position / Rotation 可调整摆放。锚点为空代表模型根节点。
约束在 FK 与 IK 后执行，并将位置、旋转、缩放写入最终 .anim。支持父级挂载链，拒绝自依赖、后代锚点和循环依赖。手动约束到已映射骨骼时，该后处理会覆盖原来的重定向结果。固定姿态不复制参考动画的整个动作时间线；持武、收纳、攻击等不同状态宜分别保存 Profile。
当前 CommonToAnbi：从 Assets/Resource/Anim/0/Idle.anim 的 0 秒捕获 7 个 Weapon 骨骼；Anbi_Weapon_02 锚点设为 Bip001/Bip001 Pelvis，其余保留原父骨挂载；双手启用 TargetFK、向外 0.025 的模型空间偏移及身体胶囊避让。Radius、Clearance 需要按角色衣物和实际动作微调。
本轮验证：2042 项通过，覆盖四个片段的曲线绑定、时长、循环、有限值、采样帧回放，特殊骨骼跨帧挂载稳定性，缩放回放，IK 骨长保持与胶囊投影。已重新生成四个既有示例 .anim；保留原专用 Idle.anim 与原 FBX。
