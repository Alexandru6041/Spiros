#ifndef PIESEREPOSITORY_H
#define PIESEREPOSITORY_H

#include <QtQml/qqmlregistration.h>

#include "repository.h"

class PieseRepository : public Repository {
    Q_OBJECT
    QML_ELEMENT

public:
    explicit PieseRepository(QObject *parent = nullptr) : Repository(parent) {};

    Q_INVOKABLE int getCount() {
        return countFrom("piese/count_piese");
    }

    Q_INVOKABLE QVariantList listPiese(const QString &search, const QString &platforma, const QString &status, const QString &contract) {
        return queryRowsParams("piese/list_piese", QStringList { search, platforma, status, contract });
    }

    Q_INVOKABLE QVariantList getPlatformeFiltru() {
        return queryRows("piese/platforme_filtru");
    }

    Q_INVOKABLE QVariantList getPieseStats() {
        return queryRows("piese/piese_stats");
    }

    Q_INVOKABLE QVariantList getPiesaInfo(int id) {
        return queryRowsParams("piese/piesa_info", QStringList { QString::number(id) });
    }

    Q_INVOKABLE QVariantList getPiesaPerformers(int id) {
        return queryRowsParams("piese/piesa_performers", QStringList { QString::number(id) });
    }

    Q_INVOKABLE QVariantList getPiesaDistribution(int id) {
        return queryRowsParams("piese/piesa_distribution", QStringList { QString::number(id) });
    }

    Q_INVOKABLE QVariantList getPiesaContracts(int id) {
        return queryRowsParams("piese/piesa_contracts", QStringList { QString::number(id) });
    }

    Q_INVOKABLE QVariantList getPiesaAlbums(int id) {
        return queryRowsParams("piese/piesa_albums", QStringList { QString::number(id) });
    }

    Q_INVOKABLE QVariantList getPiesaCompilations(int id) {
        return queryRowsParams("piese/piesa_compilations", QStringList { QString::number(id) });
    }

    Q_INVOKABLE QVariantList getEligiblePersonsForPiesa(int id) {
        return queryRowsParams("piese/piesa_eligible_persons", QStringList { QString::number(id) });
    }

    Q_INVOKABLE QVariantList getPersonAliases(int partiId) {
        return queryRowsParams("piese/piesa_person_aliases", QStringList { QString::number(partiId) });
    }

    Q_INVOKABLE bool addPerformer(int piesaId, int partiId, const QString &aliasId) {
        return executeParams("piese/performer_add", QStringList { QString::number(piesaId), QString::number(partiId), aliasId });
    }

    Q_INVOKABLE bool removePerformer(int ppId) {
        return executeParams("piese/performer_remove", QStringList { QString::number(ppId) });
    }

    Q_INVOKABLE bool setDistribution(int piesaId, int platformaId, const QString &status, const QString &link) {
        return executeParams("piese/distribution_set", QStringList { QString::number(piesaId), QString::number(platformaId), status, link });
    }

    Q_INVOKABLE bool updatePiesa(int id, const QString &titlu, const QString &observatii) {
        return executeParams("piese/update_piesa", QStringList { QString::number(id), titlu, observatii });
    }

    Q_INVOKABLE bool deletePiesa(int id) {
        return executeParams("piese/delete_piesa", QStringList { QString::number(id) });
    }
};

#endif // PIESEREPOSITORY_H
