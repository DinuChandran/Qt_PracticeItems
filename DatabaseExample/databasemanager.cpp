#include "databasemanager.h"
#include <QSqlQuery>
#include <QDebug>
#include <QSqlError>


DatabaseManager::DatabaseManager(QObject *parent) : QObject(parent) {
    initializeDatabase();
    m_peopleModel.refresh();
}

void DatabaseManager::initializeDatabase() {
    m_db = QSqlDatabase::addDatabase("QSQLITE");
    m_db.setDatabaseName("example.db");

    if (!m_db.open()) {
        qDebug() << "Error opening database:" << m_db.lastError().text();
        return;
    }

    QSqlQuery query;
    // Create table
    query.exec("CREATE TABLE IF NOT EXISTS people (id INTEGER PRIMARY KEY, name TEXT)");

    // Insert sample data if empty
    query.exec("SELECT COUNT(*) FROM people");
    if (query.next() && query.value(0).toInt() == 0) {
        query.exec("INSERT INTO people (name) VALUES ('Alice', '23')");
        query.exec("INSERT INTO people (name) VALUES ('Bob', '25')");
        query.exec("INSERT INTO people (name) VALUES ('Charlie', '27')");
    }
}

PeopleModel* DatabaseManager::peopleModel() {
    return &m_peopleModel;
}

void DatabaseManager::addPerson(const QString &name, const QString &age) {
    if (!m_db.isOpen()) {
        qDebug() << "Database is not open!";
        return;
    }

    QSqlQuery query;
    query.prepare("INSERT INTO people (name, age) VALUES (:name, :age)");
    query.bindValue(":name", name);
    query.bindValue(":age", age);

    if (!query.exec()) {
        qDebug() << "Error inserting person:" << query.lastError().text();
    } else {
        // Refresh model after insertion
        m_peopleModel.setQuery("SELECT id, name, age FROM people");
    }
}
