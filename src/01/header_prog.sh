#!/bin/bash

function start() {
    local header_path=$1
    local count_folders=$2
    local letters_for_folders=$3
    local count_file=$4
    local letters_for_files="$file_name"
    local letters_extension="$extension"
    local size_file="$number"  # $6
    local date_now="$(date '+%d%m%y')"
    local free_space=$(df --output=avail "$header_path" | tail -n1)

    if checkMemory "$size_file" "$free_space"; then
        echo "Process started"
        startProgramm "$header_path" "$count_folders" "$letters_for_folders" "$count_file" "$letters_for_files" "$letters_extension" "$size_file" "$free_space"
        echo "Process finished"
    fi
}

function checkMemory() {
    local size_file="$1"
    local free_space="$2"
    local file_size_bytes=$((size_file * 1024))
    local min_free_space=$((1073741824 + file_size_bytes))

    if [[ $free_space -gt $min_free_space ]]; then
        echo "No disk space"
        return 1
    else
        return 0
    fi
}

function startProgramm() {
    local header_path=$1
    local count_folders=$2
    local letters_for_folders=$3
    local count_file=$4
    local letters_for_files=$5
    local letters_extension=$6
    local size_file=$7

    mkdir -p "${header_path}"

    if (( count_folders > 0 )); then
  
        for ((i = 0; i < count_folders; i++)); do
            if checkMemory "$size_file" "$free_space"; then
                folder_name=$(randomName "$letters_for_folders" "$count_folders")
                new_folder="$header_path/$folder_name"
                mkdir -p "$new_folder"

                echo $new_folder >> log.txt

                for ((j = 0; j < count_file; j++)); do
                    if checkMemory "$size_file" "$free_space"; then
                        file_name_res=$(randomName "$letters_for_files" "$count_file")."${letters_extension}"
                        file_path="$new_folder/$file_name_res"
                        truncate -s "${size_file}K" "$file_path"
                        echo $file_path >> log.txt
                        echo "$file_path, $date_now, ${size_file}Kb" >> log.txt
                    else 
                        break;
                    fi
                done
            else
                break;
            fi
        done

    fi
}

function randomName(){
    local name=$1
    local lenght=$2
    local random_index
    local date_now="$(date '+%d%m%y')"

   for (( i = 0; i < lenght; i++)); do
        if [[ $i -eq 0 ]]; then 
            random_index=$(( RANDOM % $lenght))
            name+=$(printf "%-${random_index}s" "" | tr ' ' "${name:$i:1}")
        else
            random_index=$(( RANDOM % 8 + 1))
            name+=$(printf "%-${random_index}s" "" | tr ' ' "${name:$i:1}")
        fi
    done
    echo "${name}_$date_now"
}