#!/usr/local/bin/fish

set THM_BG "#282828"
set THM_BLACK "#3c3836"
set THM_BLACK2 "#928374"
set THM_BRIGHTBLACK "#a89984"
set THM_RED "#cc241d"
set THM_GREEN "#98971a"
set THM_YELLOW "#d79921"
set THM_BLUE "#458588"
set THM_MAGENTA "#b16286"
set THM_CYAN "#689d6a"
set THM_GRAY "#a89984"
set THM_FG "#ebdbb2"

set STATUS_FG $THM_BG
set STATUS_BG $THM_RED
set PATH_FG $THM_BG
set PATH_BG $THM_BLUE
set GIT_FG $THM_BRIGHTBLACK
set GIT_BG $THM_BLACK
set RIGHT_FG $THM_BG
set RIGHT_BG $THM_BLUE

function segment
  set CONTENT "$argv[1]"
  printf "%s" $CONTENT
end

function path_segment
  set PATH_STRING "$argv[1]"
  set GIT "$argv[2]"
  set_color $PATH_FG
  set_color -b $PATH_BG
  printf " "
  segment $PATH_STRING
  printf " "
end

function git_segment 
  set GIT "$argv[1]"
  if [ "$GIT" != "" ]
    set_color $GIT_FG
    set_color -b $GIT_BG
    printf " "
    segment (echo $GIT | string replace '(' ' ' | string replace ')' ' ' | string trim --left --right)
    printf " "
  end
end

function right_prompt
  set_color $RIGHT_BG
  set_color -b $RIGHT_FG
  set_color -r
  printf " "
  segment (date +%T)
  printf " "
end

function status_segment
  set STATUS "$argv[1]"
  if [ "$STATUS" != "0" ]
    set_color $STATUS_FG
    set_color -b $STATUS_BG
    printf " "
    segment "$STATUS"
    printf " "
  end
end

function separator
  set BEFORE "$argv[1]"
  set AFTER "$argv[2]"

  set_color "$BEFORE"
  set_color -b "$AFTER"
  printf "\ue0bc"
end

# powerline symbols: https://github.com/ryanoasis/powerline-extra-symbols
