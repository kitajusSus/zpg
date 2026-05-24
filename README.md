
```zig 
zig build
zig build run

```




[Link do postgres libpg-fe.h](https://github.com/postgres/postgres/blob/master/src/interfaces/libpq/libpq-fe.h)



# Starting Testing
```bash 
sudo pacman -S postgresql
  sudo initdb -D /var/lib/postgres/data
  sudo systemctl start postgresql
  sudo -u postgres psql -c "CREATE USER admin WITH PASSWORD 'admin01' SUPERUSER;"
  sudo -u postgres psql -c "CREATE DATABASE postgres OWNER admin;"


# or 
❯ docker run --name pg-test \
  -e POSTGRES_USER=admin \
  -e POSTGRES_PASSWORD=admin01 \
  -e POSTGRES_DB=postgres \
  -p 5432:5432 \
  -d postgres:alpine
```

