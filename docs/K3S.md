# K3S

## Sources
- https://docs.k3s.io/architecture


- Alpine
```
sudo rc-service k3s status
```

- Debian
```
systemctl status k3s
```

## Errors

- To read error messages
    ```
    $> kubectl get nodes -v=10
    ```

- no network issue
    ```
    $> k get all
    E1219 10:11:33.971776    2706 memcache.go:381] "Couldn't get current server API group list" err="Get \"http://localhost:8080/api?timeout=32s\": dial tcp [::1]:8080: connect: connection refused"
    The connection to the server localhost:8080 was refused - did you specify the right host or port?
    ```