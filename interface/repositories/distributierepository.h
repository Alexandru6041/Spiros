#ifndef DISTRIBUTIEREPOSITORY_H
#define DISTRIBUTIEREPOSITORY_H

#include <QtQml/qqmlregistration.h>

#include "repository.h"

class DistributieRepository : public Repository {
    Q_OBJECT
    QML_ELEMENT

    public:
        explicit DistributieRepository(QObject *parent = nullptr) : Repository(parent) {};

        Q_INVOKABLE QVariantList listDistributie(const QString &platformaId, const QString &tip, const QString &status, const QString &search) {
            return queryRowsParams("distributie/list_distributie", QStringList { platformaId, tip, status, search });
        }

        Q_INVOKABLE QVariantList getDistributieCounts(const QString &platformaId, const QString &tip) {
            return queryRowsParams("distributie/distributie_counts", QStringList { platformaId, tip });
        }
};

#endif // DISTRIBUTIEREPOSITORY_H
