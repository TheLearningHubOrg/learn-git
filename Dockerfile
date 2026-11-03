# The image is a small Git toolbox that runs every example script, so the
# guide's commands behave the same on any machine with Docker.

# ---- lint: fail the build if any example script has ShellCheck warnings ------
FROM koalaman/shellcheck-alpine:stable AS lint
WORKDIR /src
COPY examples ./examples
RUN find examples -name '*.sh' -print0 | xargs -0 -r shellcheck --severity=warning --external-sources

# ---- runtime ----------------------------------------------------------------
FROM alpine:3.22 AS runtime
# git is the subject; coreutils, sed and grep keep flags identical to GNU systems.
RUN apk add --no-cache bash coreutils git grep sed gawk \
 && adduser -D learner
WORKDIR /home/learner
COPY --from=lint --chown=learner:learner /src/examples ./examples
USER learner
CMD ["bash", "examples/run-all.sh"]
