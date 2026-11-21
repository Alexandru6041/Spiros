#ifndef COLABORATORREPOSITORY_H
#define COLABORATORREPOSITORY_H

#include <QtQml/qqmlregistration.h>

#include "repository.h"

class ColaboratorRepository : public Repository {
    Q_OBJECT
    QML_ELEMENT

    public:
        explicit ColaboratorRepository(QObject *parent = nullptr) : Repository(parent) {};

        Q_INVOKABLE int getCount() {
            return countFrom("artisti/count_artisti");
        }

        Q_INVOKABLE QVariantList listColaboratori(const QString &tip, const QString &search, const QString &activ) {
            return queryRowsParams("artisti/list_colaboratori", QStringList { tip, search, activ });
        }

        Q_INVOKABLE QVariantList getArtistInfo(int id) {
            return queryRowsParams("artisti/artist_info", QStringList {QString::number(id)});
        }

        Q_INVOKABLE QVariantList getArtistAliases(int id) {
            return queryRowsParams("artisti/artist_aliases", QStringList {QString::number(id)});
        }

        Q_INVOKABLE QVariantList getArtistSongs(int id) {
            return queryRowsParams("artisti/artist_songs", QStringList { QString::number(id) });
        }

        Q_INVOKABLE QVariantList getArtistContracts(int id) {
            return queryRowsParams("artisti/artist_contracts", QStringList { QString::number(id) });
        }

        Q_INVOKABLE bool addAlias(int artistId, const QString &alias) {
            return executeParams("artisti/alias_add", QStringList { QString::number(artistId), alias });
        }

        Q_INVOKABLE bool deleteAlias(int artistId) {
            return executeParams("artisti/alias_delete", QStringList {QString::number(artistId)});
        }

        Q_INVOKABLE bool setInactive(int id) {
            return executeParams("artisti/artist_set_inactive", QStringList { QString::number(id) });
        }

        Q_INVOKABLE bool setActive(int id) {
            return executeParams("artisti/artist_set_active", QStringList { QString::number(id) });
        }

        Q_INVOKABLE bool updateArtist(int id, const QString &nume, const QString &cui, const QString &adresa, const QString & observatii) {
            return executeParams("artisti/update_artist", QStringList {QString::number(id), nume, cui, adresa, observatii});
        }

        Q_INVOKABLE QVariantList getDependencies(int id) {
            return queryRowsParams("artisti/dependencies", QStringList { QString::number(id) });
        }

        Q_INVOKABLE bool deleteArtist(int id) {
            return executeParams("artisti/delete_artist", QStringList { QString::number(id) });
        }

        Q_INVOKABLE QVariantList getRepresentations(int id) {
            return queryRowsParams("artisti/representations", QStringList { QString::number(id) });
        }

        Q_INVOKABLE QVariantList getSrlRepresentatives(int id) {
            return queryRowsParams("artisti/srl_representatives", QStringList { QString::number(id) });
        }

        Q_INVOKABLE QVariantList getSrlContracts(int id) {
            return queryRowsParams("artisti/srl_contracts", QStringList { QString::number(id) });
        }

        Q_INVOKABLE QVariantList getSrlDependencies(int id) {
            return queryRowsParams("artisti/srl_dependencies", QStringList { QString::number(id) });
        }

        Q_INVOKABLE bool addRepresentative(int firmaId, int reprezentantId, const QString &functie) {
            return executeParams("artisti/representative_add", QStringList { QString::number(firmaId), QString::number(reprezentantId), functie });
        }

        Q_INVOKABLE bool removeRepresentative(int firmaId, int reprezentantId) {
            return executeParams("artisti/representative_remove", QStringList { QString::number(firmaId), QString::number(reprezentantId) });
        }

        Q_INVOKABLE QVariantList getEligiblePersons(int firmaId) {
            return queryRowsParams("artisti/eligible_persons", QStringList { QString::number(firmaId) });
        }

};

#endif
