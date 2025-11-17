#!/bin/bash

function randomIp(){
    echo "$((RANDOM % 256)).$((RANDOM % 256)).$((RANDOM % 256)).$((RANDOM % 256))"
}


#200-OK 201-Created 
# 400-Bad Reguest 403-Forbidden 404-Not found
# 500-Internal Server Error 501-Not Implemented 502-Bad Gateway 503-Service Unavailable
function randomCode(){
    local code=(200 201 400 401 403 404 500 501 502 503)
    local result_code=${code[RANDOM % ${#code[@]}]}
    echo $result_code
}

function randomMetod(){
    local arr_metod=("GET" "POST" "PUT" "PATCH" "DELETE")
    local result_metod=${arr_metod[RANDOM % ${#arr_metod[@]}]}
    echo $result_metod
}

function randomAgent(){
    local arr_agent=("Mozilla" "Google Chrome" "Opera" "Safari" "Internet Explorer" "Microsoft Edge" "Crawler and bot" "Library and net tool")
    local result_agent=${arr_agent[RANDOM % ${#arr_agent[@]}]}
    echo $result_agent
}

function randomURL(){
    echo "/example/path/$((RANDOM % 1000))"
}

function randomNumber(){
    echo "$((RANDOM % 901 + 100))"
}

function dateNow(){
    local index=$1
    current_date=$(date '+%Y-%m-%d')
    echo "$(date -d "$current_date - $index days" '+%Y-%m-%d')"
}

function randomDate() {
    local year=$1
    local month_num=$((RANDOM % 12 + 1))
     local months=(Jan Feb Mar Apr May Jun Jul Aug Sep Oct Nov Dec)
    local month_name=${months[$month_num-1]}
    local day=$((RANDOM % 28 + 1))
    local hour=$((RANDOM % 24))
    local minute=$((RANDOM % 60))
    local second=$((RANDOM % 60))
    printf "%02d/$month_name/%04d:%02d:%02d:%02d\n" $day $year $hour $minute $second
}

function timeZone(){
    echo "$(date +"%z")"
}

function randomSize(){
    echo "$((RANDOM % 4801 + 200))"
}