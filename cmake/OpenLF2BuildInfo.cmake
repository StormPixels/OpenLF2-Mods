find_package(Git QUIET)
set(openlf2_git_hash "unknown")
if(GIT_FOUND)
    execute_process(COMMAND "${GIT_EXECUTABLE}" rev-parse --short=7 HEAD
        WORKING_DIRECTORY "${OPENLF2_SOURCE_DIR}"
        OUTPUT_VARIABLE openlf2_git_output
        OUTPUT_STRIP_TRAILING_WHITESPACE
        RESULT_VARIABLE openlf2_git_result
        ERROR_QUIET)
    if(openlf2_git_result EQUAL 0)
        set(openlf2_git_hash "${openlf2_git_output}")
    endif()
endif()
# The label on the title screen is LF2 Engine Mobile's own: its release name (the Android build passes it in
# OPENLF2_ANDROID_VERSION_NAME) rather than the OpenLF2 project version.
set(lf2em_version "${OPENLF2_VERSION}")
if(DEFINED ENV{OPENLF2_ANDROID_VERSION_NAME} AND NOT "$ENV{OPENLF2_ANDROID_VERSION_NAME}" STREQUAL "")
    set(lf2em_version "$ENV{OPENLF2_ANDROID_VERSION_NAME}")
endif()
file(CONFIGURE OUTPUT "${OPENLF2_BUILD_INFO}" CONTENT
    "#pragma once\n#define OPENLF2_BUILD_LABEL \"LF2EM ${lf2em_version} (${openlf2_git_hash})\"\n")
