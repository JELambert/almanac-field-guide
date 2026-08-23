# store

Local SQLite, one `.db` per Signal module, kept on this machine and never synced (a live database
does not belong in a file-syncing service). This directory is git-ignored except this note, so it
is intentionally empty in the skeleton: a real almanac's tables land here the moment a module
starts pulling in data.
