#!/bin/bash

function checkMemory() {
    local free_space_gb=$(freeSpace)
    local min_free_space=1

    if (( $(echo "$free_space_gb <= $min_free_space" | bc -l) )); then
        echo "No disk space"
        return 1
    else
        return 0
    fi
}

function freeSpace(){
    df --output=avail "/" | tail -n1 | awk '{print $1 / 1024 / 1024}'
}

function generateName() {
    local letters="$1"
    local min_length="$2"
    local date_now="$(date '+%d%m%y')"
    local base_name="$letters"
    local current_length=${#base_name}

    while (( current_length < min_length )); do
        local random_index=$(( RANDOM % ${#letters} ))
        base_name="${base_name}${letters:random_index:1}"
        current_length=${#base_name}
    done
    
    local result="$letters"
    local extra_chars="${base_name:${#letters}}"
    
    for ((i=0; i<${#extra_chars}; i++)); do
        local char="${extra_chars:i:1}"
        local insert_pos=$(( RANDOM % (${#result}) + 1 ))
        result="${result:0:insert_pos}${char}${result:insert_pos}"
    done
    
    echo "${result}_${date_now}"
}

function randomName(){
    local letters="$1"
    local type="$2"
    local min_length=5
    echo $(generateName "$letters" "$min_length")
}

function randomFolder() {
    local folders=()
    
    while IFS= read -r folder; do
        if [[ -n "$folder" && "$folder" != "." && "$folder" != ".." ]]; then
            if [[ ! "$folder" =~ /(bin|sbin) ]]; then
                folders+=("$folder")
            fi
        fi
    done < <(find / -type d 2>/dev/null | grep -v -E '/(bin|sbin)/' | head -100)
    
    if [ ${#folders[@]} -eq 0 ]; then
        echo "/tmp"
        return
    fi
    
    local random_index=$((RANDOM % ${#folders[@]}))
    local folder="${folders[$random_index]}"
    echo "$folder"
}

function checkBinSbin(){
    local header_path="$1"
    if [[ "$header_path" =~ /(bin|sbin) ]]; then
        return 1
    fi
    return 0
}

function startProgramm() {
    local letters_for_folders="$1"
    local letters_for_files="$2"
    local letters_extension="$3"
    local size_file_mb="$4"
    local date_now="$5"
    local size_file_kb=$((size_file_mb * 1024))
    local count_folders=$((RANDOM % 100 + 1))
    local count_file=$((RANDOM % 50 + 1))
    local folders_created=0
    
    while (( folders_created < count_folders )); do
        local free_space_gb=$(freeSpace)
        
        if (( $(echo "$free_space_gb <= 1" | bc -l) )); then
            echo "Free disk < 1 Gb"
            break
        fi
        
        if ! checkMemory; then
            echo "Insufficient memory"
            break
        fi
        
        local header_path=$(randomFolder)
        
        if checkBinSbin "$header_path"; then
            local folder_name=$(randomName "$letters_for_folders" "folder")
            local new_folder="$header_path/$folder_name"
            
            mkdir -p "$new_folder" 2>/dev/null
            if [ $? -eq 0 ]; then
                echo "$new_folder" >> log.txt
                folders_created=$((folders_created + 1))
                
                local files_created=0
                local current_file_count=$((RANDOM % count_file + 1))
                
                for ((j = 0; j < current_file_count; j++)); do
                    local current_free_space=$(freeSpace)
                    if (( $(echo "$current_free_space <= 1" | bc -l) )); then
                        echo "Free disk < 1 Gb"
                        break 2
                    fi
                    
                    local file_name_res=$(randomName "$letters_for_files" "file")."${letters_extension}"
                    local file_path="$new_folder/$file_name_res"
                    
                    dd if=/dev/zero of="$file_path" bs=1024 count="$size_file_kb" 2>/dev/null
                    
                    if [ $? -eq 0 ]; then
                        echo "$file_path, $(date '+%d.%m.%y'), ${size_file_mb}Mb" >> log.txt
                        files_created=$((files_created + 1))
                    fi
                    
                    sleep 0.01
                done
                
            fi
        fi
        
        local current_free_space=$(freeSpace)
        if (( $(echo "$current_free_space <= 1" | bc -l) )); then
            echo "Free disk < 1 Gb"
            break
        fi
    done
}

function start() {
    local letters_for_folders="$1"
    local file_spec="$2"
    local size_param="$3"
    local size_file_mb=$(echo "$size_param" | grep -oE '[0-9]+')
    
    if [[ "$file_spec" =~ ^([[:alpha:]]+)\.([[:alpha:]]+)$ ]]; then
        local letters_for_files="${BASH_REMATCH[1]}"
        local letters_extension="${BASH_REMATCH[2]}"
    else
        echo "Invalid file specification"
        return 1
    fi
    
    local date_now="$(date '+%d%m%y')"
    local free_space_gb=$(freeSpace)
    
    local script_start=$(date '+%s')
    
    echo "Script started at: $start_time"

    if (( $(echo "$free_space_gb > 1" | bc -l) )); then
        echo "Process started with free space: ${free_space_gb}GB"
        startProgramm "$letters_for_folders" "$letters_for_files" "$letters_extension" "$size_file_mb" "$date_now"
        
        local script_end=$(date '+%s')
        local end_time=$(date '+%Y-%m-%d %H:%M:%S')
        local duration=$((script_end - script_start))
        
        echo "Process finished"
        echo "Script ended at: $end_time"
        echo "Total execution time: ${duration} seconds"
        
    else
        echo "Not enough disk space to start"
    fi
}
#hello
