RUN__NPM() {
    NPM_CONFIG_CACHE=/tmp/npm-cache \
        NPM_CONFIG_USERCONFIG=/tmp/npmrc \
        NPM_CONFIG_LOGS_DIR=/tmp/npm-logs \
        command npm "$@"
}
