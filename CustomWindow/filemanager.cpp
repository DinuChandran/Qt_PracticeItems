#include "filemanager.h"
#include <QDir>
#include <QFileInfoList>
#include <QDebug>
#include <QUrl>

FileManager::FileManager(QObject *parent)
    : QObject(parent)
{
}

QStringList FileManager::listFiles(const QString &folderpath)
{
    QStringList filelist;
    QDir dir(folderpath);

    if(!dir.exists())
        return filelist;

    //List all files in folder
    QStringList filters;
    filters << "*.png" << "*.jpg" << "*.jpeg" << "*.bmp" << "*.txt";
    QFileInfoList files = dir.entryInfoList(filters, QDir::Files | QDir::Readable, QDir::Name);
    for(const QFileInfo &fileinfo : files) {
        filelist.append(fileinfo.absoluteFilePath());
    }

    return filelist;
}
