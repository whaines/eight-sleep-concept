#!/bin/zsh
# Inlines downloaded Figma assets into the prototype as data URIs so the page is self-contained.
set -e
SRC="eight-sleep-prototype.src.html"
OUT="eight-sleep-prototype.html"
cp "$SRC" "$OUT"

inline() {  # $1 token  $2 file  $3 mime
  local b64
  b64=$(base64 -i "assets/$2" | tr -d '\n')
  perl -pi -e "s|__$1__|data:$3;base64,$b64|g" "$OUT"
  printf '  %-16s %-22s %s KB\n' "$1" "$2" "$(( ${#b64} / 1024 ))"
}

inline BG            bg-sunrise@2x.png    image/png
inline POD           pod4ultra@2x.png     image/png
inline REM_HERO      rem-hero.png         image/png
inline DEEPREM_PHOTO deeprem-photo@2x.png image/png
inline IC_XMARK      icon-xmark.svg       image/svg+xml
inline SCORE_GLOW    score-glow.svg       image/svg+xml
inline SCORE_ARC     score-arc.svg        image/svg+xml
inline SCORE_DOT_IR  score-dot-inrange.svg image/svg+xml
inline SCORE_DIVIDER score-divider.svg    image/svg+xml
inline SCORE_DOT_M   score-dot-metric.svg image/svg+xml
inline IC_ARROW_UP   icon-arrow-up.svg    image/svg+xml
inline POD_PLUS      pod-plus.svg         image/svg+xml
inline POD_MINUS     pod-minus.svg        image/svg+xml
inline POD_GLOW      pod-glow.svg         image/svg+xml
inline POD_CHEVRON   pod-chevron.svg      image/svg+xml
inline POD_KNOB      pod-knob.svg         image/svg+xml
inline POD_VIBRATION pod-vibration.svg    image/svg+xml
inline POD_EL_FLAT   pod-el-flat.svg      image/svg+xml
inline POD_EL_SLEEP  pod-el-sleep.svg     image/svg+xml
inline POD_EL_RELAX  pod-el-relax.svg     image/svg+xml
inline POD_EL_READ   pod-el-read.svg      image/svg+xml
inline POD_THUMB     pod-thumb@2x.png     image/png
inline POD_TIMER     pod-timer.svg        image/svg+xml
inline POD_PAUSE     pod-pause.svg        image/svg+xml
inline POD_SLIDER    pod-slider.svg       image/svg+xml
inline POD_HOTFLASH  pod-hotflash@2x.png  image/png
inline POD_DEPARTURE pod-departure.svg    image/svg+xml
inline POD_NAV_AP    pod-nav-autopilot.svg image/svg+xml
inline POD_NAV_CTRL  pod-nav-controls.svg image/svg+xml
inline POD_NAV_CHEV  pod-nav-chevdown.svg image/svg+xml
inline LOGO          logo.svg             image/svg+xml
inline IC_AUTOPILOT  icon-autopilot.svg   image/svg+xml
inline IC_CHEVRON    icon-chevron-right.svg image/svg+xml
inline IC_BOLT       icon-bolt.svg        image/svg+xml
inline IC_MENU       icon-menu.svg        image/svg+xml
# Member activation card (179:14981). The glow is NOT the score card's: same
# 720x634 geometry but filled #ED8C57 orange where score-glow.svg is #8FB2FC blue.
# The 4px label dot has a gradient fill unlike any existing dot. Avatars are
# rectangular source photos cropped to circles, so they keep their aspect here
# and are cover-cropped in CSS.
inline MC_GLOW       mc-glow.svg          image/svg+xml
inline MC_DOT        mc-dot.svg           image/svg+xml
inline MC_AV1        mc-av1.jpg           image/jpeg
inline MC_AV2        mc-av2.jpg           image/jpeg
inline MC_AV3        mc-av3.jpg           image/jpeg
inline MC_AV4        mc-av4.jpg           image/jpeg
inline MC_AV5        mc-av5.jpg           image/jpeg
inline MC_AV6        mc-av6.jpg           image/jpeg
inline MC_AV7        mc-av7.jpg           image/jpeg
inline MC_AV8        mc-av8.jpg           image/jpeg
# Credit lockup (135:11821). Exported as SVG, not PNG: the PNG export is fully
# opaque on solid black, and the page behind it is a radial gradient, so it
# would have sat there as a visible black rectangle. The SVG's two background
# rects were removed by hand; the robot rides along as an embedded pattern.
inline COLLAB        collab.svg           image/svg+xml

# --- Menu sheet (164:14386). The chevron, close and Pod render here are NOT the
# ones already in assets/: the menu uses a stroked icon set (a 3-point polyline
# chevron, a two-line X) where the rest of the app uses filled paths, and its Pod
# render is the bare cover, not the made bed on the Pod screen. Verified by
# comparing path data and by eye, not by filename.
inline MENU_POD      menu-pod.png         image/png
inline MENU_JETLAG   menu-jetlag-bg.png   image/png
inline MENU_PLUS     menu-plus.svg        image/svg+xml
inline MENU_CLOSE    menu-close.svg       image/svg+xml
inline MENU_CHEVRON  menu-chevron.svg     image/svg+xml
inline MENU_PULSE    menu-pulse.svg       image/svg+xml
inline MENU_BED_L    menu-bed-left.svg    image/svg+xml
inline MENU_BED_R    menu-bed-right.svg   image/svg+xml
inline MENU_BED_LX   menu-bed-left-slash.svg  image/svg+xml
inline MENU_BED_RX   menu-bed-right-slash.svg image/svg+xml
inline DOT_GREEN     dot-green.svg        image/svg+xml
inline DOT_BLUE      dot-blue.svg         image/svg+xml
inline IC_DEPARTURE  icon-departure.svg   image/svg+xml
inline IC_CHECK      icon-checkmark.svg   image/svg+xml
inline IC_MOON       icon-moon-zzz.svg    image/svg+xml
inline IC_SHARE      icon-share.svg       image/svg+xml
inline IC_MORE       icon-more.svg        image/svg+xml
inline IC_INFO       icon-info.svg        image/svg+xml
inline LINE728       line-728.svg         image/svg+xml
inline TAB_HOME      tab-home.svg         image/svg+xml
inline TAB_BED       tab-bed.svg          image/svg+xml
inline TAB_RUN       tab-run.svg          image/svg+xml
inline TAB_CHART     tab-chart.svg        image/svg+xml

# --- Fitness (38:6807) ---
inline FIT_WALK       fit-walk.png         image/png
inline FIT_MEDITATION fit-meditation.png   image/png
inline FIT_MAGNESIUM  fit-magnesium.png    image/png
inline FIT_LATEX      fit-latex.png        image/png
inline FITNAV_DEP1    fitnav-dep1.svg      image/svg+xml
inline FITNAV_DEP2    fitnav-dep2.svg      image/svg+xml
inline FITNAV_DEP3    fitnav-dep3.svg      image/svg+xml
inline IC_BRAIN       ic-brain-top.svg     image/svg+xml
inline IC_RUN         ic-figure-run.svg    image/svg+xml
inline IC_RUN2        ic-figure-run2.svg   image/svg+xml

# --- Physical-fitness gauge theme (78:9168) — purple ramp vs the sleep screens' blue ---
inline SCORE_GLOW_FIT   score-glow-fit.svg        image/svg+xml
inline SCORE_ARC_FIT    score-arc-fit.svg         image/svg+xml
inline SCORE_DOT_IR_FIT score-dot-inrange-fit.svg image/svg+xml

# --- Performance (35:49597) ---
inline PERF_ARC_SLEEP   perf-arc-sleep.svg        image/svg+xml
inline PERF_ARC_PHYS    perf-arc-phys.svg         image/svg+xml
inline PERF_DOT_IR      perf-dot-inrange.svg      image/svg+xml
inline PERF_ARROW_UP    perf-arrow-up.svg         image/svg+xml
inline PERF_HYPNO       perf-hypnogram.svg        image/svg+xml
inline PERF_HYPNO_LINE  perf-hypno-line.svg       image/svg+xml
inline PERF_INFO        perf-info.svg             image/svg+xml
inline PERF_THUMB_UP    perf-thumb-up.svg         image/svg+xml
inline PERF_THUMB_DOWN  perf-thumb-down.svg       image/svg+xml
inline PERF_CHEVRON     perf-chevron.svg          image/svg+xml

# --- Home carousel: Yoga Nidra (23:46856) + Sleep Music (19:42622) ---
inline YOGA_PHOTO      yoga-nidra.png       image/png
inline AUDIO_THUMB     audio-thumb.png      image/png
inline AUDIO_WAVE      audio-wave.svg       image/svg+xml
inline AUDIO_VOL_LOW   audio-vol-low.svg    image/svg+xml
inline AUDIO_VOL_HIGH  audio-vol-high.svg   image/svg+xml
inline AUDIO_PLAY      audio-play.svg       image/svg+xml

echo
echo "remaining tokens: $(grep -o '__[A-Z_0-9]*__' "$OUT" | sort -u | tr '\n' ' ')"
echo "output: $(du -h "$OUT" | cut -f1)"
