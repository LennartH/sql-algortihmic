#!/usr/bin/env just --justfile

export PGHOST := "localhost"
export PGUSER := "algorithms"
export PGPASSWORD := "with_sql"
export PGDATABASE := "sql_algorithmic"

_default:
    @just --list --unsorted


# Start PostgreSQL container via docker compose
[group('🔧 dev env')]
@start-dev-env:
    docker compose -f _local/docker-compose.yml up -d

# Stop PostgreSQL docker container
[group('🔧 dev env')]
@stop-dev-env:
    docker compose -f _local/docker-compose.yml down

# Stop PostgreSQL docker container & delete volumes
[group('🔧 dev env')]
@clear-dev-env:
    docker compose -f _local/docker-compose.yml down --volumes


[group('🐘 PostgreSQL')]
run-psql sql-file-path *flags:
    #!/usr/bin/env bash
    set -euo pipefail

    explain=false
    options=''

    # Parse flags
    for flag in {{flags}}; do
        case $flag in
            --explain)
                explain=true
                ;;
            *)
                options+=" $flag"
                ;;
        esac
    done

    if [[ $explain == "true" ]]; then
        echo 'psql -P pager=off -c "EXPLAIN ANALYZE $(cat '{{sql-file-path}}')"' >&2
        psql -P pager=off -c "EXPLAIN ANALYZE $(cat '{{sql-file-path}}')"
    else
        echo "psql -P pager=off $options -f '{{sql-file-path}}'" >&2
        psql -P pager=off $options -f '{{sql-file-path}}'
    fi


[group('🦆 DuckDB')]
run-duckdb sql-file-path *flags:
    #!/usr/bin/env bash
    set -euo pipefail

    explain=false
    options=''

    # Parse flags
    for flag in {{flags}}; do
        case $flag in
            --explain)
                explain=true
                ;;
            --*|-*)
                options+=" -${flag##*-}"
                ;;
        esac
    done

    if [[ $explain == "true" ]]; then
        echo 'duckdb -c "EXPLAIN ANALYZE $(cat '{{sql-file-path}}')"' >&2
        duckdb -c "EXPLAIN ANALYZE $(cat '{{sql-file-path}}')"
    else
        echo "duckdb $options -f '{{sql-file-path}}'" >&2
        duckdb $options -f '{{sql-file-path}}'
    fi


[group('🐍 Python')]
run-python python-file-path *flags:
    #!/usr/bin/env bash
    set -euo pipefail

    uv run {{flags}} '{{python-file-path}}'
