#!/bin/bash
if  [ "$1" == "" ]
then
        echo "Modo de usar: $0 HOST"
        echo "Exemplo: $0 site.com.br"
else
for server in $(host -t ns $1 | cut -d " " -f 4);
do
host -l $1 $server
done
fi
