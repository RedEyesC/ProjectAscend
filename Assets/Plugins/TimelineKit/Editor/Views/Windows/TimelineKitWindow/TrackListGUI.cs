using TimelineKit.Draws;
using UnityEditor;
using UnityEngine;

namespace TimelineKit
{
    public partial class TimelineKitWindow
    {
        private const float AddTrackButtonGap = 20;
        private const float AddTrackButtonHeight = 20;
        private Rect leftRect;
        private bool isResizingLeftMargin;
        private Track _copyTrack;

        public void DrawTrackListGUI()
        {
            leftRect = view.LeftRect;
            var e = Event.current;
            var scaleRect = new Rect(leftRect.xMax - 4, leftRect.yMin, 4, leftRect.height);
            AddCursorRect(scaleRect, MouseCursor.ResizeHorizontal);
            if (e.type == EventType.MouseDown && e.button == 0 && scaleRect.Contains(e.mousePosition))
            {
                isResizingLeftMargin = true;
                e.Use();
            }
            if (isResizingLeftMargin)
            {
                view.LeftMargin = Styles.ClampLeftMargin(e.mousePosition.x + 2);
                WillRepaint = true;
            }
            if (e.rawType == EventType.MouseUp)
                isResizingLeftMargin = false;

            var searchRect = Rect.MinMaxRect(leftRect.x + 5, leftRect.y + 4, leftRect.xMax - 18, leftRect.y + 19);
            var cancelRect = Rect.MinMaxRect(searchRect.xMax, searchRect.y, leftRect.xMax - 4, searchRect.yMax);
            view.SearchString = EditorGUI.TextField(searchRect, view.SearchString, (GUIStyle)"ToolbarSeachTextField");
            if (GUI.Button(cancelRect, string.Empty, "ToolbarSeachCancelButton"))
            {
                view.SearchString = string.Empty;
                GUIUtility.keyboardControl = 0;
            }

            GUI.enabled = !IsPlay;
            var nextYPos = Styles.FIRST_TRACK_TOP_MARGIN;
            GUI.BeginGroup(leftRect);
            ShowListTracks(e, ref nextYPos);
            GUI.EndGroup();

            var addY = leftRect.y + nextYPos + AddTrackButtonGap;
            var addRect = Rect.MinMaxRect(leftRect.xMin + 10, addY, leftRect.xMax - 10, addY + AddTrackButtonHeight);
            if (GUI.Button(addRect, Lan.MenuAddTrack))
                DrawTrackContextMenu();
            GUI.enabled = true;
            GUI.color = Color.white;
        }

        private float GetTrackContentHeight()
        {
            var height = Styles.FIRST_TRACK_TOP_MARGIN + AddTrackButtonGap + AddTrackButtonHeight;
            foreach (var track in asset.Tracks)
            {
                if (!view.IsFilteredOutBySearch(track))
                    height += track.GetHeight() + Styles.TRACK_MARGINS;
            }
            return height;
        }

        private void DrawTrackContextMenu()
        {
            var menu = new GenericMenu();
            foreach (var info in EditorTools.GetAttachableTypes(typeof(Track), asset))
            {
                var path = new GUIContent(info.MenuPath);
                if (!asset.IsLocked && asset.CanAddTrackOfType(info.type))
                {
                    menu.AddItem(
                        path,
                        false,
                        () =>
                        {
                            SelectedObject = asset.AddTrack(info.type);
                            NotifyTimelineChanged(rebuildPreview: true);
                        }
                    );
                }
                else
                    menu.AddDisabledItem(path);
            }
            menu.AddSeparator("");
            if (!asset.IsLocked && asset.CanAddTrack(_copyTrack))
            {
                menu.AddItem(
                    new GUIContent(Lan.MenuPasteTrack),
                    false,
                    () =>
                    {
                        SelectedObject = asset.PasteTrack(_copyTrack);
                        NotifyTimelineChanged(rebuildPreview: true);
                    }
                );
            }
            else
                menu.AddDisabledItem(new GUIContent(Lan.MenuPasteTrack));
            menu.ShowAsContext();
        }

        /// <summary>
        /// 显示轨道列表
        /// </summary>
        void ShowListTracks(Event e, ref float nextYPos)
        {
            for (int t = 0; t < asset.Tracks.Count; t++)
            {
                var track = asset.Tracks[t];
                if (view.IsFilteredOutBySearch(track))
                    continue;
                var yPos = nextYPos;

                var trackRect = new Rect(10, yPos, leftRect.width - Styles.TRACK_RIGHT_MARGIN - 10, track.GetHeight());
                nextYPos += track.GetHeight() + Styles.TRACK_MARGINS;

                GUI.color = ColorUtility.Grey(
                    EditorGUIUtility.isProSkin ? (track.IsActive ? 0.25f : 0.2f) : (track.IsActive ? 0.9f : 0.8f)
                );
                GUI.DrawTexture(trackRect, Styles.whiteTexture);
                GUI.color = Color.white.WithAlpha(0.25f);
                GUI.Box(trackRect, string.Empty, (GUIStyle)"flow node 0");
                if (IsTrackSelected(track))
                {
                    EditorGUI.DrawRect(trackRect, Styles.TrackHeaderSelection);
                }

                if (track.IsActive && track.GetColor() != Color.white && track.GetColor().a > 0.2f)
                {
                    GUI.color = track.GetColor();
                    var colorRect = new Rect(trackRect.xMax + 1, trackRect.yMin, 2, track.GetHeight());
                    GUI.DrawTexture(colorRect, Styles.whiteTexture);
                }

                GUI.color = Color.white;

                GUI.BeginGroup(trackRect);
                TrackDraw.Draw(this, track, trackRect);
                GUI.EndGroup();

                AddCursorRect(trackRect, itemDragger.ActiveTrack == null ? MouseCursor.Link : MouseCursor.MoveArrow);

                //右键菜单
                if (e.type == EventType.ContextClick && trackRect.Contains(e.mousePosition))
                {
                    var menu = new GenericMenu();
                    menu.AddItem(
                        new GUIContent(Lan.TrackDisable),
                        !track.IsActive,
                        () =>
                        {
                            track.IsActive = !track.IsActive;
                            NotifyTimelineChanged(rebuildPreview: true);
                        }
                    );
                    menu.AddItem(
                        new GUIContent(Lan.TrackLocked),
                        track.IsLocked,
                        () =>
                        {
                            track.IsLocked = !track.IsLocked;
                            NotifyTimelineChanged();
                        }
                    );

                    menu.AddSeparator("");

                    menu.AddItem(
                        new GUIContent(Lan.TrackCopy),
                        false,
                        () =>
                        {
                            _copyTrack = TimelineJson.Clone(track);
                        }
                    );

                    if (track.GetType().RTGetAttribute<UniqueAttribute>(true) == null)
                    {
                        menu.AddItem(
                            new GUIContent(Lan.TrackReplica),
                            false,
                            () =>
                            {
                                var t1 = asset.PasteTrack(track);
                                NotifyTimelineChanged(rebuildPreview: true);
                                SelectedObject = t1;
                            }
                        );
                    }
                    else
                    {
                        menu.AddDisabledItem(new GUIContent(Lan.TrackReplica));
                    }

                    menu.AddSeparator("/");
                    if (track.IsLocked)
                    {
                        menu.AddDisabledItem(new GUIContent(Lan.TrackDelete));
                    }
                    else
                    {
                        menu.AddItem(
                            new GUIContent(Lan.TrackDelete),
                            false,
                            () =>
                            {
                                if (EditorUtility.DisplayDialog(Lan.TrackDelete, Lan.TrackDeleteTips, Lan.TipsConfirm, Lan.TipsCancel))
                                {
                                    asset.DeleteTrack(track);
                                    NotifyTimelineChanged(rebuildPreview: true);
                                }
                            }
                        );
                    }

                    menu.ShowAsContext();
                    e.Use();
                }

                //选中
                if (e.type == EventType.MouseDown && e.button == 0 && GUIUtility.hotControl == 0 && trackRect.Contains(e.mousePosition))
                {
                    SelectedObject = track;
                    if (!track.IsLocked)
                    {
                        itemDragger.BeginTrack(track);
                        CaptureItemDragControl();
                    }

                    e.Use();
                }

                var after = e.mousePosition.y >= trackRect.center.y;
                ConsiderTrackDrop(asset, after ? t + 1 : t, trackRect, after ? trackRect.yMax - 2 : trackRect.y);
            }
        }

        private void ConsiderTrackDrop(Asset destination, int index, Rect area, float markerY)
        {
            var e = Event.current;
            if (
                mousePosition.y < CenterRect.yMin
                || mousePosition.y >= TimelineBottom
                || !area.Contains(e.mousePosition)
                || !itemDragger.CanDropTrack(destination, index)
            )
            {
                return;
            }

            EditorGUI.DrawRect(new Rect(area.xMin, markerY, area.width, 2), Color.grey);
            if (e.rawType == EventType.MouseUp && e.button == 0)
            {
                trackDropAsset = destination;
                trackDropIndex = index;
            }
        }
    }
}
