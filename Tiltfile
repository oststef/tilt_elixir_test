# Use minikube registry
allow_k8s_contexts('minikube')

# DB Setup
k8s_yaml('k8s/postgres.yaml')
k8s_resource('postgres', labels=['infrastructure'])

# Build Project
docker_build(
    'phoenix-app',
    context='.',
    dockerfile='Dockerfile.dev',
    # live_update allows syncing files without rebuilding the image
    live_update=[
        sync('.', '/app'),
        run('mix compile', trigger=['./lib/**'])
    ]
)

k8s_yaml('k8s/phoenix-app.yaml') 
k8s_resource('phoenix-app', port_forwards=4000, resource_deps=['postgres'])
