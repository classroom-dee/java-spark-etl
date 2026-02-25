package com.example.etl;

import org.apache.spark.sql.Dataset;
import org.apache.spark.sql.Row;
import org.apache.spark.sql.SparkSession;

public class App 
{
    public static void main( String[] args )
    {
        SparkSession spark = SparkSession.builder()
            .appName("Java Spark ETL")
            .master("spark://spark-master:7077")
            .getOrCreate();
        
        Dataset<Row> df = spark.read()
            .option("header", "true")
            .option("inferSchema", "true")
            .csv("/data/input/Books_rating.csv");
        
        df.printSchema();
        df.show(5);

        spark.stop();
    }
}
