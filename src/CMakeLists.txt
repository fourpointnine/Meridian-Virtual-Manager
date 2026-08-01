add_executable(meridian-virtual-manager)

ecm_add_qml_module(meridian-virtual-manager
    URI
    org.kde.tutorial
)

target_sources(meridian-virtual-manager
    PRIVATE
    main.cpp
)

ecm_target_qml_sources(meridian-virtual-manager
    SOURCES
    Main.qml
)

target_link_libraries(meridian-virtual-manager
    PRIVATE
    Qt6::Quick
    Qt6::Qml
    Qt6::Gui
    Qt6::QuickControls2
    Qt6::Widgets
    KF6::I18n
    KF6::CoreAddons
    KF6::IconThemes
)

install(TARGETS meridian-virtual-manager ${KDE_INSTALL_TARGETS_DEFAULT_ARGS})

