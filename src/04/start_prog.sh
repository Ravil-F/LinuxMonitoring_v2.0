#!/bin/bash

. ./random.sh

function start(){
    local time_zone=$(timeZone)
    for ((i=0; i<5; i++)); do
        local log_file="log_$i.log"
        
        local date_now=$(dateNow "$i")
        local number=$(randomNumber)

        for ((j=0; j<number; j++)); do
            local ip=$(randomIp)
            local code=$(randomCode)
            local metod=$(randomMetod)
            local agent=$(randomAgent)
            local size=$(randomSize)
            local url_agent=$(randomURL)
            local random_date=$(randomDate "$(date -d "$date_now" '+%Y')" "$(date -d "$date_now" '+%m')" "$(date -d "$date_now" '+%d')")
            echo "$ip - - [$random_date $time_zone] \""$metod $url_agent"\" "$code" "$size" \"-\" \""$agent"\"" >> $log_file
        done
    done
}

# 192.168.1.1 - - [10/Oct/2000:13:55:36 -0700] "GET /index.html HTTP/1.1" 200 1024 "http://example.com" "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/85.0.4183.121 Safari/537.36"
# remote_addr - remote_user [time_local] 
# "request" status body_bytes_sent 
# "http_referer" "http_user_agent"

# 1. remote_addr:
#    - IP-адрес клиента, который делает запрос к серверу.

# 2. remote_user:
#    - Имя пользователя, если аутентификация использовалась. Если аутентификация не применялась, поле будет пустым.

# 3. time_local:
#    - Дата и время запроса в локальном времени, форматированный как [day/month/year:hour:minute:second zone]. Например: [10/Oct/2000:13:55:36 -0700].

# 4. request:
#    - Полный HTTP-запрос, включая метод, запрашиваемый ресурс и протокол. Например: "GET /index.html HTTP/1.1".

# 5. status:
#    - Код ответа HTTP, который возвращает сервер, например, 200 для успешного запроса, 404 для "Не найдено", и т. д.

# 6. body_bytes_sent:
#    - Число байтов, отправленных клиенту в ответе, не считая заголовков. Это может быть полезно для оценки объема данных, переданных между клиентом и сервером.

# 7. http_referer:
#    - URL страницы, с которой пришёл запрос. Это может помочь в отслеживании, откуда пришел пользователь (например, если он пришёл с поисковой системы или других сайтов).

# 8. http_user_agent:
#    - Строка User-Agent, отправляемая клиентом, которая содержит информацию о браузере, операционной системе и устройстве пользователя. Это может быть полезно для анализа трафика и понимания, какие браузеры и устройства используют посетители.