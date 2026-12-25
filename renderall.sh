#!/bin/bash

BLENDER="/Applications/Blender.app/Contents/MacOS/Blender"

FILES=(
  # main
  "$HOME/Desktop/website-files/website_design_main.blend"

  # hovers
  "$HOME/Desktop/website-files/website_design_linkedin_hover.blend"
  "$HOME/Desktop/website-files/website_design_github_hover.blend"
  # "$HOME/Desktop/website-files/website_design_lehigh_hover.blend" this one Im redoing
  "$HOME/Desktop/website-files/website_design_blender_hover.blend"
  "$HOME/Desktop/website-files/website_design_drone_hover.blend"

  #clicks
  "$HOME/Desktop/website-files/website_design_lehigh_click.blend"
  "$HOME/Desktop/website-files/website_design_linkedin_click.blend"
  # "$HOME/Desktop/website-files/website_design_blender_click.blend" not done
)

echo "rendering: main, linkedin hover, github hover, blender hover, drone hover, lehigh click, linkedin click"
echo "in that order"
echo "starting now"
echo "\n"

for FILE in "${FILES[@]}"; do
  echo "Rendering $FILE..."
  "$BLENDER" -b "$FILE" -a
done

echo "All renders finished!"

