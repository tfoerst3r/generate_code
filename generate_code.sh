#!/bin/bash

# SPDX-FileCopyrightText: 2026 tfoerst3r <32761865+tfoerst3r@users.noreply.github.com>
#
# SPDX-License-Identifier: MIT

#: Title       : project
#: Description : Rapper to generate varies project structrues
#: Note        : Put this file in your PATH variable and make it executable and add a corresponding SCRIPT_FOLDER.

#=====================#
#==== DEFINITIONS ====#
#=====================#

#---------------------#
#----- Variables -----#
#---------------------#
project_true=0
print_output_true=1

SCRIPT_NAME=$(basename "$0")
SCRIPT_FOLDER=projects_code
SCRIPT_LOCATION=$(dirname $(which project))/projects
#---------------------#
#----- Functions -----#
#---------------------#

function BASH {
/usr/bin/env bash $@
}

#---------------------#

function print_content { (
#-- shows new created content
echo "----------------------------------"
echo "-- Code '$NAME_PROJECT' Project is created --"
echo "----------------------------------"
) }

#---------------------#

function die {
    local scrname=$(basename "$0")
    echo "$scrname: $1" >&2
    exit 1
}

#---------------------#

function msg() {
    local scrname=$(basename "$0")
    echo "$scrname: $1" >&2
}

#---------------------#

function msg_noarg() {
    echo "-----------------------------------"
    echo "-- Nothing was done. --------------"
    echo "-- No project type was declared. --"
    echo "-----------------------------------"
}

#---------------------#

trap cleanup 1 2 3 9 15

#---------------------#
function cleanup() {
  #echo "Execution aborted."
  #rm -rf "$TMP"
  exit
}

function printhelp() {
cat <<-EOM

Generates the basic project folder structure for different applications.
Individual project script are stored under >> $HOME/bin/$SCRIPT_FOLDER/ <<

REQUIREMENTS:
  - none

USAGE: 
  project code [OPTION] 

EXAMPLES:
  project code --help
  project code ARG [OPTION]

ARGs:

   -h   --help  print help message and exit
   python       generates python project structure

DESCRIPTION: 
   
   ARGS are based on the sub-scripts arguments. 
   See help of the sub-scripts for more informations
   
   example:

   $> project code python --help.

EOM
}

#---------------------#

function argparser {
while [ -n "$1" ]; do
  case $1 in
    -h        | --help  ) printhelp && exit 0 ;;
    -q        | --quiet ) print_output_true=0; shift 1; ;;
    python              ) project_true=1; NAME_PROJECT=generate_code_python;        shift 1; args=$@; break ;;
    -*                  ) msg "unknown option (ignored): $1" && exit 1 ;;
    --                  ) shift; break ;;
    *                   ) msg "unknown project (ignored): $1" && exit 1 ;;
  esac
done
}


#=======================#
#===== MAIN SCRIPT =====#
#=======================#
    
#-- Argument parser --#
argparser $@

#-- Checks of you want to create a project
if [[ $project_true == 1 ]]; then

    #-- checks if an argument is called --help
    case $args in
      -h | --help )
         echo 
         BASH $SCRIPT_LOCATION/$SCRIPT_FOLDER/$NAME_PROJECT $args
         exit 0
         ;;
    esac      
    
    #-- if not --help then do the following
    $BASH $SCRIPT_LOCATION/$SCRIPT_FOLDER/$NAME_PROJECT $args
    
    #-- check for exit status return from the SCRIPT, if == 1 then exit
    if [[ $? == 1 ]]; then
        exit 1
    fi

    #-- prints new created content
    if [[ $print_output_true == 1 ]]; then
        print_content 
    fi 
    
    exit 0

else
    
    msg_noarg
    exit 1

fi
   

