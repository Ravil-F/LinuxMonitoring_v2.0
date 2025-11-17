#!/bin/bash

function cleanLog(){
    local clean_log=$1
    
    if [[ ! -f "$clean_log" ]]; then
        echo "Log-file '$clean_log' no fined."
        return
    fi

    while IFS= read -r line; do
        if [[ -e $line ]]; then
            echo "Delete: $line"
            file_path=$(echo "$line" | awk '{print $1}')
            rm -rf "$file_path"
        fi
    done < "$clean_log"

    rm -rf "$clean_log"

    echo "Clean log-file finished."
}

function cleanDateTime(){
    local start_date="$1"
    local start_time="$2"
    local end_date="$3"
    local end_time="$4"

    local start_datetime="${start_date} ${start_time}"
    local end_datetime="${end_date} ${end_time}"

    if [[ -z "$start_date" || -z "$start_time" || -z "$end_date" || -z "$end_time" ]]; then
        echo "Enter time range for deletion:"
        while true; do
            read -p "Start date (YYYY-MM-DD): " start_date
            read -p "Start time (HH:MM): " start_time
            start_datetime="${start_date} ${start_time}"
            
            if [[ "$start_datetime" =~ ^[0-9]{4}-[0-9]{2}-[0-9]{2}\ [0-9]{2}:[0-9]{2}$ ]]; then
                break
            else
                echo "Invalid format. Use: YYYY-MM-DD HH:MM"
            fi
        done
        
        while true; do
            read -p "End date (YYYY-MM-DD): " end_date
            read -p "End time (HH:MM): " end_time
            end_datetime="${end_date} ${end_time}"
            
            if [[ "$end_datetime" =~ ^[0-9]{4}-[0-9]{2}-[0-9]{2}\ [0-9]{2}:[0-9]{2}$ ]]; then
                break
            else
                echo "Invalid format. Use: YYYY-MM-DD HH:MM"
            fi
        done
    fi

    if ! date -d "$start_datetime" >/dev/null 2>&1; then
        echo "Error: Invalid start date/time: $start_datetime"
        return 1
    fi
    
    if ! date -d "$end_datetime" >/dev/null 2>&1; then
        echo "Error: Invalid end date/time: $end_datetime"
        return 1
    fi

    echo "Searching for created items between: $start_datetime and $end_datetime"
    
    local deleted_count=0
    local search_paths=("/home" "/tmp" "/var/tmp" "/opt" "/usr/local" "/root")
    
    for path in "${search_paths[@]}"; do
        if [[ -d "$path" ]]; then
            echo "Searching in: $path"
            
            while IFS= read -r item; do
                if [[ -n "$item" && -e "$item" ]]; then
                    echo "Deleting: $item"
                    if [[ -f "$item" ]]; then
                        rm -f "$item"
                    elif [[ -d "$item" ]]; then
                        rm -rf "$item"
                    fi
                    
                    if [[ $? -eq 0 ]]; then
                        ((deleted_count++))
                    else
                        echo "Warning: Failed to delete: $item"
                    fi
                fi
            done < <(find "$path" \( -type f -o -type d \) -newermt "$start_datetime" ! -newermt "$end_datetime" 2>/dev/null)
        fi
    done

    echo "Cleaning by date/time finished."
}

function cleanMask(){
    local mask="$1"

    if [[ -z "$mask" ]]; then
        echo "Error: Name mask required"
        return 1
    fi

    echo "Searching for items matching mask: $mask"
    
    local count=0
    local safe_paths=("/home" "/tmp" "/var/tmp" "/opt" "/usr/local" "/var/log")
    
    for path in "${safe_paths[@]}"; do
        if [[ -d "$path" ]]; then
            echo "Searching in: $path"
            
            while IFS= read -r item; do
                if [[ -n "$item" && -e "$item" ]]; then
                    if [[ -f "$item" ]]; then
                        rm -f "$item"
                    elif [[ -d "$item" ]]; then
                        rm -rf "$item"
                    fi
                    
                    if [[ $? -eq 0 ]]; then
                        ((count++))
                    else
                        echo "Warning: Failed to delete $item"
                    fi
                fi
            done < <(find "$path" \( -type f -o -type d \) -name "*${mask}*" 2>/dev/null)
        fi
    done

    echo "Cleaning by mask finished"
}