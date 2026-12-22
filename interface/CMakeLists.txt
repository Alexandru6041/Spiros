cmake_minimum_required(VERSION 3.16)

project(interface VERSION 0.1 LANGUAGES CXX C)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick)

qt_standard_project_setup(REQUIRES 6.10)

# Content of downloaded design from Figma to Qt or similar
if (EXISTS "${CMAKE_CURRENT_LIST_DIR}/importedcontent/CMakeLists.txt")
    add_subdirectory(${CMAKE_CURRENT_LIST_DIR}/importedcontent)
endif()

set(MACOSX_BUNDLE_ICON_FILE spiros.icns)
set(app_icon_macos "${CMAKE_CURRENT_SOURCE_DIR}/icons/app/spiros.icns")
set_source_files_properties(${app_icon_macos} PROPERTIES MACOSX_PACKAGE_LOCATION "Resources")

qt_add_executable(appinterface
    main.cpp
    ${app_icon_macos}
)

qt_add_qml_module(appinterface
    URI interface
    QML_FILES
        Main.qml
        SOURCES
            database.h
            database.cpp

            queryloader.h
            queryloader.cpp

            repositories/platformrepository.h

            repositories/colaboratorrepository.h

            repositories/pieserepository.h

            repositories/contractrepository.h

            repositories/albumrepository.h

            repositories/distributierepository.h


            repositories/repository.h
            repositories/repository.cpp


        RESOURCES
            icons/svgs/regular/eye.svg
            icons/svgs/regular/eye-slash.svg
            icons/svgs/solid/exclamation-triangle.svg

            icons/platforms/applemusic.svg
            icons/platforms/spotify.svg
            icons/platforms/youtube.svg

            icons/app/spiros.png


            queries/artisti/count_artisti.sql
            queries/artisti/list_colaboratori.sql
            queries/artisti/artist_aliases.sql
            queries/artisti/artist_contracts.sql
            queries/artisti/artist_info.sql
            queries/artisti/artist_songs.sql
            queries/artisti/alias_add.sql
            queries/artisti/alias_delete.sql
            queries/artisti/artist_set_inactive.sql
            queries/artisti/artist_set_active.sql
            queries/artisti/update_artist.sql
            queries/artisti/dependencies.sql
            queries/artisti/delete_artist.sql
            queries/artisti/representations.sql
            queries/artisti/srl_representatives.sql
            queries/artisti/srl_contracts.sql
            queries/artisti/srl_dependencies.sql
            queries/artisti/representative_add.sql
            queries/artisti/representative_remove.sql
            queries/artisti/eligible_persons.sql


            queries/piese/count_piese.sql
            queries/piese/delete_orphaned_by_artist.sql
            queries/piese/list_piese.sql
            queries/piese/piese_stats.sql
            queries/piese/platforme_filtru.sql
            queries/piese/piesa_info.sql
            queries/piese/piesa_performers.sql
            queries/piese/piesa_distribution.sql
            queries/piese/piesa_contracts.sql
            queries/piese/piesa_albums.sql
            queries/piese/piesa_compilations.sql
            queries/piese/piesa_eligible_persons.sql
            queries/piese/piesa_person_aliases.sql
            queries/piese/performer_add.sql
            queries/piese/performer_remove.sql
            queries/piese/distribution_set.sql
            queries/piese/update_piesa.sql
            queries/piese/delete_piesa.sql

            queries/platforme/top_platforms.sql

            queries/contracte/count_contracte.sql

            queries/album/list_lansari.sql
            queries/album/lansari_stats.sql
            queries/album/album_add.sql
            queries/album/compilatie_add.sql
            queries/album/album_info.sql
            queries/album/album_tracks.sql
            queries/album/album_eligible_tracks.sql
            queries/album/album_track_add.sql
            queries/album/album_track_remove.sql
            queries/album/album_artists.sql
            queries/album/album_eligible_artists.sql
            queries/album/album_artist_add.sql
            queries/album/album_artist_remove.sql
            queries/album/album_distribution.sql
            queries/album/album_distribution_set.sql
            queries/album/album_contracts.sql
            queries/album/update_album.sql
            queries/album/delete_album.sql
            queries/album/compilatie_info.sql
            queries/album/compilatie_tracks.sql
            queries/album/compilatie_eligible_tracks.sql
            queries/album/compilatie_track_add.sql
            queries/album/compilatie_track_remove.sql
            queries/album/compilatie_distribution.sql
            queries/album/compilatie_distribution_set.sql
            queries/album/compilatie_contracts.sql
            queries/album/update_compilatie.sql
            queries/album/delete_compilatie.sql

            queries/distributie/list_distributie.sql
            queries/distributie/distributie_counts.sql



        QML_FILES Dashboard.qml
        QML_FILES Auth.qml

)
# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1.
# If you are developing for iOS or macOS you should consider setting an
# explicit, fixed bundle identifier manually though.
set_target_properties(appinterface PROPERTIES
#    MACOSX_BUNDLE_GUI_IDENTIFIER com.example.appinterface
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(appinterface
    PRIVATE Qt6::Quick
)

target_include_directories(appinterface PRIVATE
    ../database/include
    ../config/include
    ../connection/include
    ../security/include

    repositories
)

target_sources(appinterface PRIVATE
    ../database/database.c
    ../database/database_connect.c
    ../config/config.c
    ../connection/helpers/socket_helper.c
    ../security/src/sha256.c
    ../security/src/hmac.c
    ../security/src/pbkdf2.c
    ../security/src/base64.c
    ../security/src/scram.c
    ../security/src/password_input.c
)

install(TARGETS appinterface
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
