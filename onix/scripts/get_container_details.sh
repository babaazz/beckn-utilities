#!/bin/bash
get_container_ip() {
    # Prefer localhost for host-based access to published ports
    if [[ "${PREFER_LOCALHOST}" == "1" ]]; then
        echo "127.0.0.1"
        return
    fi

    container_name=$1
    container_ip=$(docker inspect -f '{{range .NetworkSettings.Networks}}{{.IPAddress}}{{end}}' $container_name)
    echo $container_ip
}

#get_container_ip $1