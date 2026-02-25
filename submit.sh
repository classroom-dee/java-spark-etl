#!/bin/bash

set -a
source .env
set +a

BUILD=spark-etl-1.0-SNAPSHOT.jar

cd spark-app/spark-etl
# Always-build is cleaner,,, I think🤔
mvn clean package

if ! docker ps -a --format '{{.Names}}' | grep -q ^$MASTER-$PROJ$; then
    echo "Start the Spark cluster first!"
    exit 1
fi

docker cp ./target/$BUILD $MASTER-$PROJ:/tmp

# TODO: parameterize the result jar and inside pom.xml as well
# TODO: export path for spark-submit ?
# --deploy-mode client is default
docker exec -it $MASTER-$PROJ /opt/spark/bin/spark-submit \
    --deploy-mode client \
    --class com.example.etl.App \
    --master spark://$MASTER:$MASTER_PORT \
    /tmp/$BUILD