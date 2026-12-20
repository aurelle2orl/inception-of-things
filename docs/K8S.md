# Kubernetes

## Setting up nginx
- Deployment
  - add image nginx

- Service
  - expose an application to the cluster
  - Each pod gets own IP address
  - `ClusterIP`
    - No external access. To allow external connection:
      ```
      kubectl port-forward svc/app-one 8080:80
      curl http://localhost:8080
      ```
  - `NodeProt`
    - Expose the service on each Node IP at a static port 
      ```
      curl http://192.168.56.110:31650
      ```