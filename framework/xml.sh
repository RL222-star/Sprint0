#!/bin/bash

# Définition des variables
CHEMIN_SERVLET="/home/rova/SERVLET"
CHEMIN_TOMCAT="/home/rova/tomcat/tomcat"
APP_NAME="framework"
SRC_DIR="$CHEMIN_SERVLET/$APP_NAME/src/main/java"
WEB_DIR="$CHEMIN_SERVLET/$APP_NAME/src/main/webapp"
BUILD_DIR="build"
LIB_DIR="$CHEMIN_TOMCAT/lib"
TOMCAT_WEBAPPS="$CHEMIN_TOMCAT/webapps"
SERVLET_API_JAR="$LIB_DIR/servlet-api.jar"

# Nettoyage et création du répertoire temporaire
rm -rf $BUILD_DIR
mkdir -p $BUILD_DIR/WEB-INF/classes
cp $CHEMIN_SERVLET/$APP_NAME/src/main/xml/web.xml $BUILD_DIR/WEB-INF/

# Compilation des fichiers Java avec le JAR des Servlets
find $SRC_DIR -name "*.java" > sources.txt
javac -cp $SERVLET_API_JAR -d $BUILD_DIR/WEB-INF/classes @sources.txt
rm sources.txt

# Copier les fichiers web (web.xml, JSP, etc.)
cp -r $WEB_DIR/* $BUILD_DIR/

# Générer le fichier .war dans le dossier build
cd $BUILD_DIR || exit
jar -cvf $APP_NAME.war *
cd ..

# Déploiement dans Tomcat
cp -f $BUILD_DIR/$APP_NAME.war $TOMCAT_WEBAPPS/

echo ""

echo "Déploiement terminé. Redémarrez Tomcat si nécessaire."

echo ""
