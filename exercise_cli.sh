#!/usr/bin/env bash
# 倉敷市の標高と土地利用を切り出す

gdal vector filter --where "city_name = '倉敷市'" data/raw/okayama_city.fgb data/work/kurashiki.fgb --overwrite
gdal raster reproject -d EPSG:6673 -r bilinear --resolution 30,30 data/raw/dem/dem_N34E133.tif data/work/dem_N34E133_6673.tif --overwrite
gdal raster clip --like data/work/kurashiki.fgb data/work/dem_N34E133_6673.tif data/work/dem_kurashiki.tif --overwrite
gdal vector reproject -d EPSG:6673 data/raw/okayama_landuse.fgb data/work/landuse_6673.fgb --overwrite
gdal vector clip --like data/work/kurashiki.fgb data/work/landuse_6673.fgb data/work/landuse_kurashiki.fgb --overwrite