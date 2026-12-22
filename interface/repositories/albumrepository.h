#ifndef ALBUMREPOSITORY_H
#define ALBUMREPOSITORY_H

#include <QtQml/qqmlregistration.h>

#include "repository.h"

class AlbumRepository : public Repository {
    Q_OBJECT
    QML_ELEMENT

    public:
        explicit AlbumRepository(QObject *parent = nullptr) : Repository(parent) {};

        Q_INVOKABLE QVariantList listLansari(const QString &tip, const QString &search) {
            return queryRowsParams("album/list_lansari", QStringList { tip, search });
        }

        Q_INVOKABLE QVariantList getLansariStats() {
            return queryRows("album/lansari_stats");
        }

        Q_INVOKABLE int addAlbum(const QString &nume, const QString &dataLansare) {
            QVariantList rows = queryRowsParams("album/album_add", QStringList { nume, dataLansare });

            if(rows.isEmpty())
                return -1;

            return rows.first().toMap().value("id").toInt();
        }

        Q_INVOKABLE int addCompilatie(const QString &nume, const QString &dataLansare) {
            QVariantList rows = queryRowsParams("album/compilatie_add", QStringList { nume, dataLansare });

            if(rows.isEmpty())
                return -1;

            return rows.first().toMap().value("id").toInt();
        }


        ///Album
        Q_INVOKABLE QVariantList getAlbumInfo(int id) {
            return queryRowsParams("album/album_info", QStringList { QString::number(id) });
        }

        Q_INVOKABLE QVariantList getAlbumTracks(int id) {
            return queryRowsParams("album/album_tracks", QStringList { QString::number(id) });
        }

        Q_INVOKABLE QVariantList getAlbumEligibleTracks(int id) {
            return queryRowsParams("album/album_eligible_tracks", QStringList { QString::number(id) });
        }

        Q_INVOKABLE bool addAlbumTrack(int albumId, int piesaId) {
            return executeParams("album/album_track_add", QStringList { QString::number(albumId), QString::number(piesaId) });
        }

        Q_INVOKABLE bool removeAlbumTrack(int albumId, int piesaId) {
            return executeParams("album/album_track_remove", QStringList { QString::number(albumId), QString::number(piesaId) });
        }

        Q_INVOKABLE QVariantList getAlbumArtists(int id) {
            return queryRowsParams("album/album_artists", QStringList { QString::number(id) });
        }

        Q_INVOKABLE QVariantList getAlbumEligibleArtists(int id) {
            return queryRowsParams("album/album_eligible_artists", QStringList { QString::number(id) });
        }

        Q_INVOKABLE bool addAlbumArtist(int albumId, int partiId) {
            return executeParams("album/album_artist_add", QStringList { QString::number(albumId), QString::number(partiId) });
        }

        Q_INVOKABLE bool removeAlbumArtist(int albumId, int partiId) {
            return executeParams("album/album_artist_remove", QStringList { QString::number(albumId), QString::number(partiId) });
        }

        Q_INVOKABLE QVariantList getAlbumDistribution(int id) {
            return queryRowsParams("album/album_distribution", QStringList { QString::number(id) });
        }

        Q_INVOKABLE bool setAlbumDistribution(int albumId, int platformaId, const QString &status, const QString &link) {
            return executeParams("album/album_distribution_set", QStringList { QString::number(albumId), QString::number(platformaId), status, link });
        }

        Q_INVOKABLE QVariantList getAlbumContracts(int id) {
            return queryRowsParams("album/album_contracts", QStringList { QString::number(id) });
        }

        Q_INVOKABLE bool updateAlbum(int id, const QString &nume, const QString &dataLansare, const QString &observatii) {
            return executeParams("album/update_album", QStringList { QString::number(id), nume, dataLansare, observatii });
        }

        Q_INVOKABLE bool deleteAlbum(int id) {
            return executeParams("album/delete_album", QStringList { QString::number(id) });
        }


        ///Compilatii
        Q_INVOKABLE QVariantList getCompilatieInfo(int id) {
            return queryRowsParams("album/compilatie_info", QStringList { QString::number(id) });
        }

        Q_INVOKABLE QVariantList getCompilatieTracks(int id) {
            return queryRowsParams("album/compilatie_tracks", QStringList { QString::number(id) });
        }

        Q_INVOKABLE QVariantList getCompilatieEligibleTracks(int id) {
            return queryRowsParams("album/compilatie_eligible_tracks", QStringList { QString::number(id) });
        }

        Q_INVOKABLE bool addCompilatieTrack(int compilatieId, int piesaId) {
            return executeParams("album/compilatie_track_add", QStringList { QString::number(compilatieId), QString::number(piesaId) });
        }

        Q_INVOKABLE bool removeCompilatieTrack(int compilatieId, int piesaId) {
            return executeParams("album/compilatie_track_remove", QStringList { QString::number(compilatieId), QString::number(piesaId) });
        }

        Q_INVOKABLE QVariantList getCompilatieDistribution(int id) {
            return queryRowsParams("album/compilatie_distribution", QStringList { QString::number(id) });
        }

        Q_INVOKABLE bool setCompilatieDistribution(int compilatieId, int platformaId, const QString &status, const QString &link) {
            return executeParams("album/compilatie_distribution_set", QStringList { QString::number(compilatieId), QString::number(platformaId), status, link });
        }

        Q_INVOKABLE QVariantList getCompilatieContracts(int id) {
            return queryRowsParams("album/compilatie_contracts", QStringList { QString::number(id) });
        }

        Q_INVOKABLE bool updateCompilatie(int id, const QString &nume, const QString &dataLansare, const QString &observatii) {
            return executeParams("album/update_compilatie", QStringList { QString::number(id), nume, dataLansare, observatii });
        }

        Q_INVOKABLE bool deleteCompilatie(int id) {
            return executeParams("album/delete_compilatie", QStringList { QString::number(id) });
        }
};

#endif // ALBUMREPOSITORY_H
