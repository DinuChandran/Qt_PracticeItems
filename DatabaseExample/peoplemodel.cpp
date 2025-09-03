#include "peoplemodel.h"
#include <QSqlQuery>

PeopleModel::PeopleModel(QObject *parent) : QSqlQueryModel(parent) {
    refresh();
}

QVariant PeopleModel::data(const QModelIndex &index, int role) const {
    if (!index.isValid()) return QVariant();

    switch (role) {
    case IdRole:
        return QSqlQueryModel::data(this->index(index.row(), 0), Qt::DisplayRole);
    case NameRole:
        return QSqlQueryModel::data(this->index(index.row(), 1), Qt::DisplayRole);
    case AgeRole:
        return QSqlQueryModel::data(this->index(index.row(), 2), Qt::DisplayRole);
    default:
        return QVariant();
    }
}

QHash<int, QByteArray> PeopleModel::roleNames() const {
    QHash<int, QByteArray> roles;
    roles[IdRole] = "id";
    roles[NameRole] = "name";
    roles[AgeRole] = "age";
    return roles;
}

void PeopleModel::refresh() {
    this->setQuery("SELECT id, name, age FROM people");
}
