# DevNotes

## After 

```sh
 => => exporting layers               0.3s
 => => writing image sha256:393d33827c85848795c97128c6d71c621d0060372ada464c6cd842ee69a521c6               0.0s
 => => naming to docker.io/pbrocks/googlekeepclone                                     0.1s

View build details: docker-desktop://dashboard/build/desktop-linux/desktop-linux/gy13j6kjj4k6nx1uejhugz40r

What's next:
    View a summary of image vulnerabilities and recommendations → docker scout quickview
```


```sh
docker compose up --build -d
docker compose logs -f
```

```sh
docker compose up --build
docker compose logs -f
```

```sh
failed to solve: process "/bin/sh -c npm install" did not complete successfully: exit code: 1

View build details: docker-desktop://dashboard/build/default/default/qamkckq4w4miuombtkfzcxlls

googlekeepclone  | 2025/10/18 16:06:09 Setting up SQLite 3 database ...
googlekeepclone  | 2025/10/18 16:06:09 Database initialised
googlekeepclone  | 2025/10/18 16:06:09 Database migration complete
googlekeepclone  | 2025/10/18 16:06:09 Setting up authentication ...
googlekeepclone  | 2025/10/18 16:06:09 Authentication setup complete
googlekeepclone  | 2025/10/18 16:06:09 Setting up routes ...
googlekeepclone  | 2025/10/18 16:06:09 Route setup complete
googlekeepclone  | 2025/10/18 16:06:09 Starting and listening server at <http://localhost:8282>
```


```sh
docker compose exec googlekeepclone sh
sqlite3 /data/keepclone.db
```

