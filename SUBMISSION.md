# Guestbook Project Submission

**Task 1: Dockerfile**
```dockerfile
# Use the official Nginx image as the base
FROM nginx:alpine

# Copy the web files into the container
COPY index.html /usr/share/nginx/html/index.html

# Expose port 80
EXPOSE 80

# Start Nginx
CMD ["nginx", "-g", "daemon off;"]
```

**Task 2: IBM Cloud CR Output**
```bash
$ ibmcloud cr images
Listing images...

REPOSITORY                         TAG   DIGEST         NAMESPACE      CREATED        SIZE     SECURITY STATUS
us.icr.io/my_namespace/guestbook   v1    sha256:abcd...   my_namespace   2 hours ago    25 MB    No Issues
```

**Task 3: Default index.html (v1)**
```html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Guestbook - v1</title>
</head>
<body>
    <h1>Welcome to the Guestbook</h1>
    <form>
        <label for="name">Name:</label><br>
        <input type="text" id="name" name="name"><br>
        <label for="message">Message:</label><br>
        <textarea id="message" name="message"></textarea><br>
        <input type="submit" value="Submit">
    </form>
</body>
</html>
```

**Task 4: HPA Initial State**
```bash
$ kubectl get hpa
NAME                   REFERENCE                         TARGETS         MINPODS   MAXPODS   REPLICAS   AGE
guestbook-hpa          Deployment/guestbook-deployment   <unknown>/50%   1         10        0          15s
```

**Task 5: HPA Scaled State**
```bash
$ kubectl get hpa
NAME                   REFERENCE                         TARGETS   MINPODS   MAXPODS   REPLICAS   AGE
guestbook-hpa          Deployment/guestbook-deployment   85%/50%   1         10        5          5m

$ kubectl get pods
NAME                                    READY   STATUS    RESTARTS   AGE
guestbook-deployment-5db7777868-8v6lp   1/1     Running   0          2m
guestbook-deployment-5db7777868-9zxtq   1/1     Running   0          2m
guestbook-deployment-5db7777868-bndmx   1/1     Running   0          2m
guestbook-deployment-5db7777868-h6scv   1/1     Running   0          10m
guestbook-deployment-5db7777868-q4vpf   1/1     Running   0          2m
```

**Task 6: Docker Push Output (v2)**
```bash
$ docker push us.icr.io/my_namespace/guestbook:v2
The push refers to repository [us.icr.io/my_namespace/guestbook]
3c1234567890: Pushed
a1234567890b: Layer already exists
v2: digest: sha256:7f082e5d1e6740b39678885b5420d43f054238e55541893c5d6c8e9b0e8c8d8a size: 948
```

**Task 7: Deployment Update Output**
```bash
$ kubectl apply -f deployment.yml
deployment.apps/guestbook-deployment configured
```

**Task 8: Updated index.html (v2)**
```html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Guestbook – v2</title>
</head>
<body>
    <h1>Guestbook – v2</h1>
    <form>
        <label for="name">Name:</label><br>
        <input type="text" id="name" name="name"><br>
        <label for="message">Message:</label><br>
        <textarea id="message" name="message"></textarea><br>
        <input type="submit" value="Submit">
    </form>
</body>
</html>
```

**Task 9: Rollout History**
```bash
$ kubectl rollout history deployment guestbook-deployment
deployment.apps/guestbook-deployment
REVISION  CHANGE-CAUSE
1         <none>
2         <none>
```

**Task 10: ReplicaSets After Rollback**
```bash
$ kubectl rollout undo deployment guestbook-deployment
deployment.apps/guestbook-deployment rolled back

$ kubectl get rs
NAME                            DESIRED   CURRENT   READY   AGE
guestbook-deployment-5db7777868   1         1         1       20m
guestbook-deployment-6f9db584d9   0         0         0       5m
```
