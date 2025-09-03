#ifndef DATABASEMANAGER_H
#define DATABASEMANAGER_H

#include <QObject>
#include <QSqlDatabase>
#include "peoplemodel.h"

class DatabaseManager : public QObject {
    Q_OBJECT
    Q_PROPERTY(PeopleModel* peopleModel READ peopleModel CONSTANT)

public:
    explicit DatabaseManager(QObject *parent = nullptr);
    PeopleModel* peopleModel();

public slots:
    void addPerson(const QString &name, const QString &age);

private:
    void initializeDatabase();
    QSqlDatabase m_db;
    PeopleModel m_peopleModel;
};

#endif // DATABASEMANAGER_H
