#ifndef PEOPLEMODEL_H
#define PEOPLEMODEL_H

#include <QSqlQueryModel>

class PeopleModel : public QSqlQueryModel {
    Q_OBJECT
public:
    explicit PeopleModel(QObject *parent = nullptr);

    enum Roles {
        IdRole = Qt::UserRole + 1,
        NameRole,
        AgeRole
    };

    QVariant data(const QModelIndex &index, int role) const override;
    QHash<int, QByteArray> roleNames() const override;

    void refresh();
};

#endif // PEOPLEMODEL_H
