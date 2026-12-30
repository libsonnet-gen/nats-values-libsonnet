{
  config: {
    cluster: {
      // Transforms each element using the function f.
      mapPatch(f): { config+: { cluster+: { patch: std.map(f, super.patch) } } },
      // apply to generated route URLs that connect to other pods in the StatefulSet
      routeURLs: {
        // Default: `"cluster.local"`
        withK8sClusterDomain(k8sClusterDomain): { config+: { cluster+: { routeURLs+: { k8sClusterDomain: k8sClusterDomain } } } },
        withPassword(password): { config+: { cluster+: { routeURLs+: { password: password } } } },
        // set to true to use FQDN in route URLs
        //
        // Default: `false`
        withUseFQDN(useFQDN): { config+: { cluster+: { routeURLs+: { useFQDN: useFQDN } } } },
        // if both user and password are set, they will be added to route URLs and the cluster authorization block
        withUser(user): { config+: { cluster+: { routeURLs+: { user: user } } } },
      },
      tls: {
        // Transforms each element using the function f.
        mapPatch(f): { config+: { cluster+: { tls+: { patch: std.map(f, super.patch) } } } },
        // Default: `"tls.crt"`
        withCert(cert): { config+: { cluster+: { tls+: { cert: cert } } } },
        // Default: `"/etc/nats-certs/cluster"`
        withDir(dir): { config+: { cluster+: { tls+: { dir: dir } } } },
        // Default: `false`
        withEnabled(enabled): { config+: { cluster+: { tls+: { enabled: enabled } } } },
        // Default: `"tls.key"`
        withKey(key): { config+: { cluster+: { tls+: { key: key } } } },
        // merge or patch the tls config https://docs.nats.io/running-a-nats-service/configuration/securing_nats/tls
        withMerge(merge): { config+: { cluster+: { tls+: { merge: merge } } } },
        // merge or patch the tls config https://docs.nats.io/running-a-nats-service/configuration/securing_nats/tls
        //
        // **Note:** This function merges passed data with existing values
        withMergeMixin(merge): { config+: { cluster+: { tls+: { merge+: merge } } } },
        withPatch(patch): { config+: { cluster+: { tls+: { patch: if std.isArray(v=patch) then patch else [patch] } } } },
        // **Note:** This function appends passed data to existing values
        withPatchMixin(patch): { config+: { cluster+: { tls+: { patch+: if std.isArray(v=patch) then patch else [patch] } } } },
        // set secretName in order to mount an existing secret to dir
        withSecretName(secretName): { config+: { cluster+: { tls+: { secretName: secretName } } } },
      },
      // Default: `false`
      withEnabled(enabled): { config+: { cluster+: { enabled: enabled } } },
      // merge or patch the cluster config https://docs.nats.io/running-a-nats-service/configuration/clustering/cluster_config
      withMerge(merge): { config+: { cluster+: { merge: merge } } },
      // merge or patch the cluster config https://docs.nats.io/running-a-nats-service/configuration/clustering/cluster_config
      //
      // **Note:** This function merges passed data with existing values
      withMergeMixin(merge): { config+: { cluster+: { merge+: merge } } },
      // set to false to allow cluster nodes to advertise their addresses so that clients can reconnect without extra DNS lookups. If clients are behind a load balancer it is best to leave this as is.
      //
      // Default: `true`
      withNoAdvertise(noAdvertise): { config+: { cluster+: { noAdvertise: noAdvertise } } },
      withPatch(patch): { config+: { cluster+: { patch: if std.isArray(v=patch) then patch else [patch] } } },
      // **Note:** This function appends passed data to existing values
      withPatchMixin(patch): { config+: { cluster+: { patch+: if std.isArray(v=patch) then patch else [patch] } } },
      // Default: `6222`
      withPort(port): { config+: { cluster+: { port: port } } },
      // must be 2 or higher when jetstream is enabled
      //
      // Default: `3`
      withReplicas(replicas): { config+: { cluster+: { replicas: replicas } } },
      // apply to generated route URLs that connect to other pods in the StatefulSet
      withRouteURLs(routeURLs): { config+: { cluster+: { routeURLs: routeURLs } } },
      // apply to generated route URLs that connect to other pods in the StatefulSet
      //
      // **Note:** This function merges passed data with existing values
      withRouteURLsMixin(routeURLs): { config+: { cluster+: { routeURLs+: routeURLs } } },
      withTls(tls): { config+: { cluster+: { tls: tls } } },
      // **Note:** This function merges passed data with existing values
      withTlsMixin(tls): { config+: { cluster+: { tls+: tls } } },
    },
    gateway: {
      // Transforms each element using the function f.
      mapPatch(f): { config+: { gateway+: { patch: std.map(f, super.patch) } } },
      tls: {
        // Transforms each element using the function f.
        mapPatch(f): { config+: { gateway+: { tls+: { patch: std.map(f, super.patch) } } } },
        // Default: `"tls.crt"`
        withCert(cert): { config+: { gateway+: { tls+: { cert: cert } } } },
        // Default: `"/etc/nats-certs/gateway"`
        withDir(dir): { config+: { gateway+: { tls+: { dir: dir } } } },
        // Default: `false`
        withEnabled(enabled): { config+: { gateway+: { tls+: { enabled: enabled } } } },
        // Default: `"tls.key"`
        withKey(key): { config+: { gateway+: { tls+: { key: key } } } },
        // merge or patch the tls config https://docs.nats.io/running-a-nats-service/configuration/securing_nats/tls
        withMerge(merge): { config+: { gateway+: { tls+: { merge: merge } } } },
        // merge or patch the tls config https://docs.nats.io/running-a-nats-service/configuration/securing_nats/tls
        //
        // **Note:** This function merges passed data with existing values
        withMergeMixin(merge): { config+: { gateway+: { tls+: { merge+: merge } } } },
        withPatch(patch): { config+: { gateway+: { tls+: { patch: if std.isArray(v=patch) then patch else [patch] } } } },
        // **Note:** This function appends passed data to existing values
        withPatchMixin(patch): { config+: { gateway+: { tls+: { patch+: if std.isArray(v=patch) then patch else [patch] } } } },
        // set secretName in order to mount an existing secret to dir
        withSecretName(secretName): { config+: { gateway+: { tls+: { secretName: secretName } } } },
      },
      // Default: `false`
      withEnabled(enabled): { config+: { gateway+: { enabled: enabled } } },
      // merge or patch the gateway config https://docs.nats.io/running-a-nats-service/configuration/gateways/gateway#gateway-configuration-block
      withMerge(merge): { config+: { gateway+: { merge: merge } } },
      // merge or patch the gateway config https://docs.nats.io/running-a-nats-service/configuration/gateways/gateway#gateway-configuration-block
      //
      // **Note:** This function merges passed data with existing values
      withMergeMixin(merge): { config+: { gateway+: { merge+: merge } } },
      withPatch(patch): { config+: { gateway+: { patch: if std.isArray(v=patch) then patch else [patch] } } },
      // **Note:** This function appends passed data to existing values
      withPatchMixin(patch): { config+: { gateway+: { patch+: if std.isArray(v=patch) then patch else [patch] } } },
      // Default: `7222`
      withPort(port): { config+: { gateway+: { port: port } } },
      withTls(tls): { config+: { gateway+: { tls: tls } } },
      // **Note:** This function merges passed data with existing values
      withTlsMixin(tls): { config+: { gateway+: { tls+: tls } } },
    },
    jetstream: {
      fileStore: {
        pvc: {
          // Transforms each element using the function f.
          mapPatch(f): { config+: { jetstream+: { fileStore+: { pvc+: { patch: std.map(f, super.patch) } } } } },
          // Default: `true`
          withEnabled(enabled): { config+: { jetstream+: { fileStore+: { pvc+: { enabled: enabled } } } } },
          // merge or patch the jetstream pvc https://kubernetes.io/docs/reference/generated/kubernetes-api/v1.24/#persistentvolumeclaim-v1-core
          withMerge(merge): { config+: { jetstream+: { fileStore+: { pvc+: { merge: merge } } } } },
          // merge or patch the jetstream pvc https://kubernetes.io/docs/reference/generated/kubernetes-api/v1.24/#persistentvolumeclaim-v1-core
          //
          // **Note:** This function merges passed data with existing values
          withMergeMixin(merge): { config+: { jetstream+: { fileStore+: { pvc+: { merge+: merge } } } } },
          // defaults to "{{ include "nats.fullname" $ }}-js"
          withName(name): { config+: { jetstream+: { fileStore+: { pvc+: { name: name } } } } },
          withPatch(patch): { config+: { jetstream+: { fileStore+: { pvc+: { patch: if std.isArray(v=patch) then patch else [patch] } } } } },
          // **Note:** This function appends passed data to existing values
          withPatchMixin(patch): { config+: { jetstream+: { fileStore+: { pvc+: { patch+: if std.isArray(v=patch) then patch else [patch] } } } } },
          // Default: `"10Gi"`
          withSize(size): { config+: { jetstream+: { fileStore+: { pvc+: { size: size } } } } },
          withStorageClassName(storageClassName): { config+: { jetstream+: { fileStore+: { pvc+: { storageClassName: storageClassName } } } } },
        },
        // Default: `"/data"`
        withDir(dir): { config+: { jetstream+: { fileStore+: { dir: dir } } } },
        // Default: `true`
        withEnabled(enabled): { config+: { jetstream+: { fileStore+: { enabled: enabled } } } },
        // defaults to the PVC size
        withMaxSize(maxSize): { config+: { jetstream+: { fileStore+: { maxSize: maxSize } } } },
        withPvc(pvc): { config+: { jetstream+: { fileStore+: { pvc: pvc } } } },
        // **Note:** This function merges passed data with existing values
        withPvcMixin(pvc): { config+: { jetstream+: { fileStore+: { pvc+: pvc } } } },
      },
      // Transforms each element using the function f.
      mapPatch(f): { config+: { jetstream+: { patch: std.map(f, super.patch) } } },
      memoryStore: {
        // Default: `false`
        withEnabled(enabled): { config+: { jetstream+: { memoryStore+: { enabled: enabled } } } },
        // ensure that container has a sufficient memory limit greater than maxSize
        //
        // Default: `"1Gi"`
        withMaxSize(maxSize): { config+: { jetstream+: { memoryStore+: { maxSize: maxSize } } } },
      },
      // Default: `false`
      withEnabled(enabled): { config+: { jetstream+: { enabled: enabled } } },
      withFileStore(fileStore): { config+: { jetstream+: { fileStore: fileStore } } },
      // **Note:** This function merges passed data with existing values
      withFileStoreMixin(fileStore): { config+: { jetstream+: { fileStore+: fileStore } } },
      withMemoryStore(memoryStore): { config+: { jetstream+: { memoryStore: memoryStore } } },
      // **Note:** This function merges passed data with existing values
      withMemoryStoreMixin(memoryStore): { config+: { jetstream+: { memoryStore+: memoryStore } } },
      // merge or patch the jetstream config https://docs.nats.io/running-a-nats-service/configuration#jetstream
      withMerge(merge): { config+: { jetstream+: { merge: merge } } },
      // merge or patch the jetstream config https://docs.nats.io/running-a-nats-service/configuration#jetstream
      //
      // **Note:** This function merges passed data with existing values
      withMergeMixin(merge): { config+: { jetstream+: { merge+: merge } } },
      withPatch(patch): { config+: { jetstream+: { patch: if std.isArray(v=patch) then patch else [patch] } } },
      // **Note:** This function appends passed data to existing values
      withPatchMixin(patch): { config+: { jetstream+: { patch+: if std.isArray(v=patch) then patch else [patch] } } },
    },
    leafnodes: {
      // Transforms each element using the function f.
      mapPatch(f): { config+: { leafnodes+: { patch: std.map(f, super.patch) } } },
      tls: {
        // Transforms each element using the function f.
        mapPatch(f): { config+: { leafnodes+: { tls+: { patch: std.map(f, super.patch) } } } },
        // Default: `"tls.crt"`
        withCert(cert): { config+: { leafnodes+: { tls+: { cert: cert } } } },
        // Default: `"/etc/nats-certs/leafnodes"`
        withDir(dir): { config+: { leafnodes+: { tls+: { dir: dir } } } },
        // Default: `false`
        withEnabled(enabled): { config+: { leafnodes+: { tls+: { enabled: enabled } } } },
        // Default: `"tls.key"`
        withKey(key): { config+: { leafnodes+: { tls+: { key: key } } } },
        // merge or patch the tls config https://docs.nats.io/running-a-nats-service/configuration/securing_nats/tls
        withMerge(merge): { config+: { leafnodes+: { tls+: { merge: merge } } } },
        // merge or patch the tls config https://docs.nats.io/running-a-nats-service/configuration/securing_nats/tls
        //
        // **Note:** This function merges passed data with existing values
        withMergeMixin(merge): { config+: { leafnodes+: { tls+: { merge+: merge } } } },
        withPatch(patch): { config+: { leafnodes+: { tls+: { patch: if std.isArray(v=patch) then patch else [patch] } } } },
        // **Note:** This function appends passed data to existing values
        withPatchMixin(patch): { config+: { leafnodes+: { tls+: { patch+: if std.isArray(v=patch) then patch else [patch] } } } },
        // set secretName in order to mount an existing secret to dir
        withSecretName(secretName): { config+: { leafnodes+: { tls+: { secretName: secretName } } } },
      },
      // Default: `false`
      withEnabled(enabled): { config+: { leafnodes+: { enabled: enabled } } },
      // merge or patch the leafnodes config https://docs.nats.io/running-a-nats-service/configuration/leafnodes/leafnode_conf
      withMerge(merge): { config+: { leafnodes+: { merge: merge } } },
      // merge or patch the leafnodes config https://docs.nats.io/running-a-nats-service/configuration/leafnodes/leafnode_conf
      //
      // **Note:** This function merges passed data with existing values
      withMergeMixin(merge): { config+: { leafnodes+: { merge+: merge } } },
      withPatch(patch): { config+: { leafnodes+: { patch: if std.isArray(v=patch) then patch else [patch] } } },
      // **Note:** This function appends passed data to existing values
      withPatchMixin(patch): { config+: { leafnodes+: { patch+: if std.isArray(v=patch) then patch else [patch] } } },
      // Default: `7422`
      withPort(port): { config+: { leafnodes+: { port: port } } },
      withTls(tls): { config+: { leafnodes+: { tls: tls } } },
      // **Note:** This function merges passed data with existing values
      withTlsMixin(tls): { config+: { leafnodes+: { tls+: tls } } },
    },
    // Transforms each element using the function f.
    mapPatch(f): { config+: { patch: std.map(f, super.patch) } },
    monitor: {
      tls: {
        // config.nats.tls must be enabled also when enabled, monitoring port will use HTTPS with the options from config.nats.tls if promExporter is also enabled, consider setting promExporter.monitorDomain
        //
        // Default: `false`
        withEnabled(enabled): { config+: { monitor+: { tls+: { enabled: enabled } } } },
      },
      // Default: `true`
      withEnabled(enabled): { config+: { monitor+: { enabled: enabled } } },
      // Default: `8222`
      withPort(port): { config+: { monitor+: { port: port } } },
      withTls(tls): { config+: { monitor+: { tls: tls } } },
      // **Note:** This function merges passed data with existing values
      withTlsMixin(tls): { config+: { monitor+: { tls+: tls } } },
    },
    mqtt: {
      // Transforms each element using the function f.
      mapPatch(f): { config+: { mqtt+: { patch: std.map(f, super.patch) } } },
      tls: {
        // Transforms each element using the function f.
        mapPatch(f): { config+: { mqtt+: { tls+: { patch: std.map(f, super.patch) } } } },
        // Default: `"tls.crt"`
        withCert(cert): { config+: { mqtt+: { tls+: { cert: cert } } } },
        // Default: `"/etc/nats-certs/mqtt"`
        withDir(dir): { config+: { mqtt+: { tls+: { dir: dir } } } },
        // Default: `false`
        withEnabled(enabled): { config+: { mqtt+: { tls+: { enabled: enabled } } } },
        // Default: `"tls.key"`
        withKey(key): { config+: { mqtt+: { tls+: { key: key } } } },
        // merge or patch the tls config https://docs.nats.io/running-a-nats-service/configuration/securing_nats/tls
        withMerge(merge): { config+: { mqtt+: { tls+: { merge: merge } } } },
        // merge or patch the tls config https://docs.nats.io/running-a-nats-service/configuration/securing_nats/tls
        //
        // **Note:** This function merges passed data with existing values
        withMergeMixin(merge): { config+: { mqtt+: { tls+: { merge+: merge } } } },
        withPatch(patch): { config+: { mqtt+: { tls+: { patch: if std.isArray(v=patch) then patch else [patch] } } } },
        // **Note:** This function appends passed data to existing values
        withPatchMixin(patch): { config+: { mqtt+: { tls+: { patch+: if std.isArray(v=patch) then patch else [patch] } } } },
        // set secretName in order to mount an existing secret to dir
        withSecretName(secretName): { config+: { mqtt+: { tls+: { secretName: secretName } } } },
      },
      // Default: `false`
      withEnabled(enabled): { config+: { mqtt+: { enabled: enabled } } },
      // merge or patch the mqtt config https://docs.nats.io/running-a-nats-service/configuration/mqtt/mqtt_config
      withMerge(merge): { config+: { mqtt+: { merge: merge } } },
      // merge or patch the mqtt config https://docs.nats.io/running-a-nats-service/configuration/mqtt/mqtt_config
      //
      // **Note:** This function merges passed data with existing values
      withMergeMixin(merge): { config+: { mqtt+: { merge+: merge } } },
      withPatch(patch): { config+: { mqtt+: { patch: if std.isArray(v=patch) then patch else [patch] } } },
      // **Note:** This function appends passed data to existing values
      withPatchMixin(patch): { config+: { mqtt+: { patch+: if std.isArray(v=patch) then patch else [patch] } } },
      // Default: `1883`
      withPort(port): { config+: { mqtt+: { port: port } } },
      withTls(tls): { config+: { mqtt+: { tls: tls } } },
      // **Note:** This function merges passed data with existing values
      withTlsMixin(tls): { config+: { mqtt+: { tls+: tls } } },
    },
    nats: {
      tls: {
        // Transforms each element using the function f.
        mapPatch(f): { config+: { nats+: { tls+: { patch: std.map(f, super.patch) } } } },
        // Default: `"tls.crt"`
        withCert(cert): { config+: { nats+: { tls+: { cert: cert } } } },
        // Default: `"/etc/nats-certs/nats"`
        withDir(dir): { config+: { nats+: { tls+: { dir: dir } } } },
        // Default: `false`
        withEnabled(enabled): { config+: { nats+: { tls+: { enabled: enabled } } } },
        // Default: `"tls.key"`
        withKey(key): { config+: { nats+: { tls+: { key: key } } } },
        // merge or patch the tls config https://docs.nats.io/running-a-nats-service/configuration/securing_nats/tls
        withMerge(merge): { config+: { nats+: { tls+: { merge: merge } } } },
        // merge or patch the tls config https://docs.nats.io/running-a-nats-service/configuration/securing_nats/tls
        //
        // **Note:** This function merges passed data with existing values
        withMergeMixin(merge): { config+: { nats+: { tls+: { merge+: merge } } } },
        withPatch(patch): { config+: { nats+: { tls+: { patch: if std.isArray(v=patch) then patch else [patch] } } } },
        // **Note:** This function appends passed data to existing values
        withPatchMixin(patch): { config+: { nats+: { tls+: { patch+: if std.isArray(v=patch) then patch else [patch] } } } },
        // set secretName in order to mount an existing secret to dir
        withSecretName(secretName): { config+: { nats+: { tls+: { secretName: secretName } } } },
      },
      // Default: `4222`
      withPort(port): { config+: { nats+: { port: port } } },
      withTls(tls): { config+: { nats+: { tls: tls } } },
      // **Note:** This function merges passed data with existing values
      withTlsMixin(tls): { config+: { nats+: { tls+: tls } } },
    },
    profiling: {
      // Default: `false`
      withEnabled(enabled): { config+: { profiling+: { enabled: enabled } } },
      // Default: `65432`
      withPort(port): { config+: { profiling+: { port: port } } },
    },
    resolver: {
      // Transforms each element using the function f.
      mapPatch(f): { config+: { resolver+: { patch: std.map(f, super.patch) } } },
      pvc: {
        // Transforms each element using the function f.
        mapPatch(f): { config+: { resolver+: { pvc+: { patch: std.map(f, super.patch) } } } },
        // Default: `true`
        withEnabled(enabled): { config+: { resolver+: { pvc+: { enabled: enabled } } } },
        // merge or patch the pvc https://kubernetes.io/docs/reference/generated/kubernetes-api/v1.24/#persistentvolumeclaim-v1-core
        withMerge(merge): { config+: { resolver+: { pvc+: { merge: merge } } } },
        // merge or patch the pvc https://kubernetes.io/docs/reference/generated/kubernetes-api/v1.24/#persistentvolumeclaim-v1-core
        //
        // **Note:** This function merges passed data with existing values
        withMergeMixin(merge): { config+: { resolver+: { pvc+: { merge+: merge } } } },
        // defaults to "{{ include "nats.fullname" $ }}-resolver"
        withName(name): { config+: { resolver+: { pvc+: { name: name } } } },
        withPatch(patch): { config+: { resolver+: { pvc+: { patch: if std.isArray(v=patch) then patch else [patch] } } } },
        // **Note:** This function appends passed data to existing values
        withPatchMixin(patch): { config+: { resolver+: { pvc+: { patch+: if std.isArray(v=patch) then patch else [patch] } } } },
        // Default: `"1Gi"`
        withSize(size): { config+: { resolver+: { pvc+: { size: size } } } },
        withStorageClassName(storageClassName): { config+: { resolver+: { pvc+: { storageClassName: storageClassName } } } },
      },
      // Default: `"/data/resolver"`
      withDir(dir): { config+: { resolver+: { dir: dir } } },
      // Default: `false`
      withEnabled(enabled): { config+: { resolver+: { enabled: enabled } } },
      // merge or patch the resolver https://docs.nats.io/running-a-nats-service/configuration/securing_nats/auth_intro/jwt/resolver
      withMerge(merge): { config+: { resolver+: { merge: merge } } },
      // merge or patch the resolver https://docs.nats.io/running-a-nats-service/configuration/securing_nats/auth_intro/jwt/resolver
      //
      // **Note:** This function merges passed data with existing values
      withMergeMixin(merge): { config+: { resolver+: { merge+: merge } } },
      withPatch(patch): { config+: { resolver+: { patch: if std.isArray(v=patch) then patch else [patch] } } },
      // **Note:** This function appends passed data to existing values
      withPatchMixin(patch): { config+: { resolver+: { patch+: if std.isArray(v=patch) then patch else [patch] } } },
      withPvc(pvc): { config+: { resolver+: { pvc: pvc } } },
      // **Note:** This function merges passed data with existing values
      withPvcMixin(pvc): { config+: { resolver+: { pvc+: pvc } } },
    },
    websocket: {
      // service must be enabled also
      ingress: {
        // Transforms each element using the function f.
        mapHosts(f): { config+: { websocket+: { ingress+: { hosts: std.map(f, super.hosts) } } } },
        // Transforms each element using the function f.
        mapPatch(f): { config+: { websocket+: { ingress+: { patch: std.map(f, super.patch) } } } },
        // sets to the ingress class name
        withClassName(className): { config+: { websocket+: { ingress+: { className: className } } } },
        // Default: `false`
        withEnabled(enabled): { config+: { websocket+: { ingress+: { enabled: enabled } } } },
        // must contain at least 1 host otherwise ingress will not be created
        withHosts(hosts): { config+: { websocket+: { ingress+: { hosts: if std.isArray(v=hosts) then hosts else [hosts] } } } },
        // must contain at least 1 host otherwise ingress will not be created
        //
        // **Note:** This function appends passed data to existing values
        withHostsMixin(hosts): { config+: { websocket+: { ingress+: { hosts+: if std.isArray(v=hosts) then hosts else [hosts] } } } },
        // merge or patch the ingress https://kubernetes.io/docs/reference/generated/kubernetes-api/v1.24/#ingress-v1-networking-k8s-io
        withMerge(merge): { config+: { websocket+: { ingress+: { merge: merge } } } },
        // merge or patch the ingress https://kubernetes.io/docs/reference/generated/kubernetes-api/v1.24/#ingress-v1-networking-k8s-io
        //
        // **Note:** This function merges passed data with existing values
        withMergeMixin(merge): { config+: { websocket+: { ingress+: { merge+: merge } } } },
        // defaults to "{{ include "nats.fullname" $ }}-ws"
        withName(name): { config+: { websocket+: { ingress+: { name: name } } } },
        withPatch(patch): { config+: { websocket+: { ingress+: { patch: if std.isArray(v=patch) then patch else [patch] } } } },
        // **Note:** This function appends passed data to existing values
        withPatchMixin(patch): { config+: { websocket+: { ingress+: { patch+: if std.isArray(v=patch) then patch else [patch] } } } },
        // Default: `"/"`
        withPath(path): { config+: { websocket+: { ingress+: { path: path } } } },
        // Default: `"Exact"`
        withPathType(pathType): { config+: { websocket+: { ingress+: { pathType: pathType } } } },
        // set to an existing secret name to enable TLS on the ingress; applies to all hosts
        withTlsSecretName(tlsSecretName): { config+: { websocket+: { ingress+: { tlsSecretName: tlsSecretName } } } },
      },
      // Transforms each element using the function f.
      mapPatch(f): { config+: { websocket+: { patch: std.map(f, super.patch) } } },
      tls: {
        // Transforms each element using the function f.
        mapPatch(f): { config+: { websocket+: { tls+: { patch: std.map(f, super.patch) } } } },
        // Default: `"tls.crt"`
        withCert(cert): { config+: { websocket+: { tls+: { cert: cert } } } },
        // Default: `"/etc/nats-certs/websocket"`
        withDir(dir): { config+: { websocket+: { tls+: { dir: dir } } } },
        // Default: `false`
        withEnabled(enabled): { config+: { websocket+: { tls+: { enabled: enabled } } } },
        // Default: `"tls.key"`
        withKey(key): { config+: { websocket+: { tls+: { key: key } } } },
        // merge or patch the tls config https://docs.nats.io/running-a-nats-service/configuration/securing_nats/tls
        withMerge(merge): { config+: { websocket+: { tls+: { merge: merge } } } },
        // merge or patch the tls config https://docs.nats.io/running-a-nats-service/configuration/securing_nats/tls
        //
        // **Note:** This function merges passed data with existing values
        withMergeMixin(merge): { config+: { websocket+: { tls+: { merge+: merge } } } },
        withPatch(patch): { config+: { websocket+: { tls+: { patch: if std.isArray(v=patch) then patch else [patch] } } } },
        // **Note:** This function appends passed data to existing values
        withPatchMixin(patch): { config+: { websocket+: { tls+: { patch+: if std.isArray(v=patch) then patch else [patch] } } } },
        // set secretName in order to mount an existing secret to dir
        withSecretName(secretName): { config+: { websocket+: { tls+: { secretName: secretName } } } },
      },
      // Default: `false`
      withEnabled(enabled): { config+: { websocket+: { enabled: enabled } } },
      // service must be enabled also
      withIngress(ingress): { config+: { websocket+: { ingress: ingress } } },
      // service must be enabled also
      //
      // **Note:** This function merges passed data with existing values
      withIngressMixin(ingress): { config+: { websocket+: { ingress+: ingress } } },
      // merge or patch the websocket config https://docs.nats.io/running-a-nats-service/configuration/websocket/websocket_conf
      withMerge(merge): { config+: { websocket+: { merge: merge } } },
      // merge or patch the websocket config https://docs.nats.io/running-a-nats-service/configuration/websocket/websocket_conf
      //
      // **Note:** This function merges passed data with existing values
      withMergeMixin(merge): { config+: { websocket+: { merge+: merge } } },
      withPatch(patch): { config+: { websocket+: { patch: if std.isArray(v=patch) then patch else [patch] } } },
      // **Note:** This function appends passed data to existing values
      withPatchMixin(patch): { config+: { websocket+: { patch+: if std.isArray(v=patch) then patch else [patch] } } },
      // Default: `8080`
      withPort(port): { config+: { websocket+: { port: port } } },
      withTls(tls): { config+: { websocket+: { tls: tls } } },
      // **Note:** This function merges passed data with existing values
      withTlsMixin(tls): { config+: { websocket+: { tls+: tls } } },
    },
    withCluster(cluster): { config+: { cluster: cluster } },
    // **Note:** This function merges passed data with existing values
    withClusterMixin(cluster): { config+: { cluster+: cluster } },
    withGateway(gateway): { config+: { gateway: gateway } },
    // **Note:** This function merges passed data with existing values
    withGatewayMixin(gateway): { config+: { gateway+: gateway } },
    withJetstream(jetstream): { config+: { jetstream: jetstream } },
    // **Note:** This function merges passed data with existing values
    withJetstreamMixin(jetstream): { config+: { jetstream+: jetstream } },
    // period over which the server evicts all clients after the grace period https://docs.nats.io/running-a-nats-service/nats_admin/lame_duck_mode lameDuckGracePeriod + lameDuckDuration + 20s shutdown overhead
    //
    // Default: `"30s"`
    withLameDuckDuration(lameDuckDuration): { config+: { lameDuckDuration: lameDuckDuration } },
    // period the server waits after entering lame duck mode before starting to evict clients
    //
    // Default: `"10s"`
    withLameDuckGracePeriod(lameDuckGracePeriod): { config+: { lameDuckGracePeriod: lameDuckGracePeriod } },
    withLeafnodes(leafnodes): { config+: { leafnodes: leafnodes } },
    // **Note:** This function merges passed data with existing values
    withLeafnodesMixin(leafnodes): { config+: { leafnodes+: leafnodes } },
    // will yield the config: { include ./my-config.conf; }, }, include ./my-config-last.conf; }
    withMerge(merge): { config+: { merge: merge } },
    // will yield the config: { include ./my-config.conf; }, }, include ./my-config-last.conf; }
    //
    // **Note:** This function merges passed data with existing values
    withMergeMixin(merge): { config+: { merge+: merge } },
    withMonitor(monitor): { config+: { monitor: monitor } },
    // **Note:** This function merges passed data with existing values
    withMonitorMixin(monitor): { config+: { monitor+: monitor } },
    withMqtt(mqtt): { config+: { mqtt: mqtt } },
    // **Note:** This function merges passed data with existing values
    withMqttMixin(mqtt): { config+: { mqtt+: mqtt } },
    withNats(nats): { config+: { nats: nats } },
    // **Note:** This function merges passed data with existing values
    withNatsMixin(nats): { config+: { nats+: nats } },
    withPatch(patch): { config+: { patch: if std.isArray(v=patch) then patch else [patch] } },
    // **Note:** This function appends passed data to existing values
    withPatchMixin(patch): { config+: { patch+: if std.isArray(v=patch) then patch else [patch] } },
    withProfiling(profiling): { config+: { profiling: profiling } },
    // **Note:** This function merges passed data with existing values
    withProfilingMixin(profiling): { config+: { profiling+: profiling } },
    withResolver(resolver): { config+: { resolver: resolver } },
    // **Note:** This function merges passed data with existing values
    withResolverMixin(resolver): { config+: { resolver+: resolver } },
    // adds a prefix to the server name, which defaults to the pod name helpful for ensuring server name is unique in a super cluster
    //
    // Default: `""`
    withServerNamePrefix(serverNamePrefix): { config+: { serverNamePrefix: serverNamePrefix } },
    withWebsocket(websocket): { config+: { websocket: websocket } },
    // **Note:** This function merges passed data with existing values
    withWebsocketMixin(websocket): { config+: { websocket+: websocket } },
  },
  // config map
  configMap: {
    // Transforms each element using the function f.
    mapPatch(f): { configMap+: { patch: std.map(f, super.patch) } },
    // merge or patch the config map https://kubernetes.io/docs/reference/generated/kubernetes-api/v1.24/#configmap-v1-core
    withMerge(merge): { configMap+: { merge: merge } },
    // merge or patch the config map https://kubernetes.io/docs/reference/generated/kubernetes-api/v1.24/#configmap-v1-core
    //
    // **Note:** This function merges passed data with existing values
    withMergeMixin(merge): { configMap+: { merge+: merge } },
    // defaults to "{{ include "nats.fullname" $ }}-config"
    withName(name): { configMap+: { name: name } },
    withPatch(patch): { configMap+: { patch: if std.isArray(v=patch) then patch else [patch] } },
    // **Note:** This function appends passed data to existing values
    withPatchMixin(patch): { configMap+: { patch+: if std.isArray(v=patch) then patch else [patch] } },
  },
  container: {
    image: {
      // if digest is provided, it overrides tag (example: "sha256:abcdef1234567890")
      withDigest(digest): { container+: { image+: { digest: digest } } },
      // if fullImageName is provided, it overrides registry, repository, tag, and digest
      withFullImageName(fullImageName): { container+: { image+: { fullImageName: fullImageName } } },
      withPullPolicy(pullPolicy): { container+: { image+: { pullPolicy: pullPolicy } } },
      withRegistry(registry): { container+: { image+: { registry: registry } } },
      // Default: `"nats"`
      withRepository(repository): { container+: { image+: { repository: repository } } },
      // Default: `"2.15.4-alpine"`
      withTag(tag): { container+: { image+: { tag: tag } } },
    },
    livenessProbe: {
      httpGet: {
        // Default: `"/healthz?js-enabled-only=true"`
        withPath(path): { container+: { livenessProbe+: { httpGet+: { path: path } } } },
        // Default: `"monitor"`
        withPort(port): { container+: { livenessProbe+: { httpGet+: { port: port } } } },
      },
      // Default: `3`
      withFailureThreshold(failureThreshold): { container+: { livenessProbe+: { failureThreshold: failureThreshold } } },
      withHttpGet(httpGet): { container+: { livenessProbe+: { httpGet: httpGet } } },
      // **Note:** This function merges passed data with existing values
      withHttpGetMixin(httpGet): { container+: { livenessProbe+: { httpGet+: httpGet } } },
      // Default: `10`
      withInitialDelaySeconds(initialDelaySeconds): { container+: { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Default: `30`
      withPeriodSeconds(periodSeconds): { container+: { livenessProbe+: { periodSeconds: periodSeconds } } },
      // Default: `1`
      withSuccessThreshold(successThreshold): { container+: { livenessProbe+: { successThreshold: successThreshold } } },
      // Default: `5`
      withTimeoutSeconds(timeoutSeconds): { container+: { livenessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    // Transforms each element using the function f.
    mapPatch(f): { container+: { patch: std.map(f, super.patch) } },
    // container port options must be enabled in the config section also https://kubernetes.io/docs/reference/generated/kubernetes-api/v1.24/#containerport-v1-core
    ports: {
      withCluster(cluster): { container+: { ports+: { cluster: cluster } } },
      // **Note:** This function merges passed data with existing values
      withClusterMixin(cluster): { container+: { ports+: { cluster+: cluster } } },
      withGateway(gateway): { container+: { ports+: { gateway: gateway } } },
      // **Note:** This function merges passed data with existing values
      withGatewayMixin(gateway): { container+: { ports+: { gateway+: gateway } } },
      withLeafnodes(leafnodes): { container+: { ports+: { leafnodes: leafnodes } } },
      // **Note:** This function merges passed data with existing values
      withLeafnodesMixin(leafnodes): { container+: { ports+: { leafnodes+: leafnodes } } },
      withMonitor(monitor): { container+: { ports+: { monitor: monitor } } },
      // **Note:** This function merges passed data with existing values
      withMonitorMixin(monitor): { container+: { ports+: { monitor+: monitor } } },
      withMqtt(mqtt): { container+: { ports+: { mqtt: mqtt } } },
      // **Note:** This function merges passed data with existing values
      withMqttMixin(mqtt): { container+: { ports+: { mqtt+: mqtt } } },
      withNats(nats): { container+: { ports+: { nats: nats } } },
      // **Note:** This function merges passed data with existing values
      withNatsMixin(nats): { container+: { ports+: { nats+: nats } } },
      withProfiling(profiling): { container+: { ports+: { profiling: profiling } } },
      // **Note:** This function merges passed data with existing values
      withProfilingMixin(profiling): { container+: { ports+: { profiling+: profiling } } },
      withWebsocket(websocket): { container+: { ports+: { websocket: websocket } } },
      // **Note:** This function merges passed data with existing values
      withWebsocketMixin(websocket): { container+: { ports+: { websocket+: websocket } } },
    },
    readinessProbe: {
      httpGet: {
        // Default: `"/healthz?js-server-only=true"`
        withPath(path): { container+: { readinessProbe+: { httpGet+: { path: path } } } },
        // Default: `"monitor"`
        withPort(port): { container+: { readinessProbe+: { httpGet+: { port: port } } } },
      },
      // Default: `3`
      withFailureThreshold(failureThreshold): { container+: { readinessProbe+: { failureThreshold: failureThreshold } } },
      withHttpGet(httpGet): { container+: { readinessProbe+: { httpGet: httpGet } } },
      // **Note:** This function merges passed data with existing values
      withHttpGetMixin(httpGet): { container+: { readinessProbe+: { httpGet+: httpGet } } },
      // Default: `10`
      withInitialDelaySeconds(initialDelaySeconds): { container+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Default: `10`
      withPeriodSeconds(periodSeconds): { container+: { readinessProbe+: { periodSeconds: periodSeconds } } },
      // Default: `1`
      withSuccessThreshold(successThreshold): { container+: { readinessProbe+: { successThreshold: successThreshold } } },
      // Default: `5`
      withTimeoutSeconds(timeoutSeconds): { container+: { readinessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    // probes are only applied when config.monitor is enabled scheme is set to HTTPS automatically when config.monitor.tls is enabled https://kubernetes.io/docs/reference/generated/kubernetes-api/v1.24/#probe-v1-core
    startupProbe: {
      httpGet: {
        // Default: `"/healthz"`
        withPath(path): { container+: { startupProbe+: { httpGet+: { path: path } } } },
        // Default: `"monitor"`
        withPort(port): { container+: { startupProbe+: { httpGet+: { port: port } } } },
      },
      // Default: `90`
      withFailureThreshold(failureThreshold): { container+: { startupProbe+: { failureThreshold: failureThreshold } } },
      withHttpGet(httpGet): { container+: { startupProbe+: { httpGet: httpGet } } },
      // **Note:** This function merges passed data with existing values
      withHttpGetMixin(httpGet): { container+: { startupProbe+: { httpGet+: httpGet } } },
      // Default: `10`
      withInitialDelaySeconds(initialDelaySeconds): { container+: { startupProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Default: `10`
      withPeriodSeconds(periodSeconds): { container+: { startupProbe+: { periodSeconds: periodSeconds } } },
      // Default: `1`
      withSuccessThreshold(successThreshold): { container+: { startupProbe+: { successThreshold: successThreshold } } },
      // Default: `5`
      withTimeoutSeconds(timeoutSeconds): { container+: { startupProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    withEnv(env): { container+: { env: env } },
    // **Note:** This function merges passed data with existing values
    withEnvMixin(env): { container+: { env+: env } },
    withImage(image): { container+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { container+: { image+: image } },
    withLivenessProbe(livenessProbe): { container+: { livenessProbe: livenessProbe } },
    // **Note:** This function merges passed data with existing values
    withLivenessProbeMixin(livenessProbe): { container+: { livenessProbe+: livenessProbe } },
    // merge or patch the container https://kubernetes.io/docs/reference/generated/kubernetes-api/v1.24/#container-v1-core
    withMerge(merge): { container+: { merge: merge } },
    // merge or patch the container https://kubernetes.io/docs/reference/generated/kubernetes-api/v1.24/#container-v1-core
    //
    // **Note:** This function merges passed data with existing values
    withMergeMixin(merge): { container+: { merge+: merge } },
    withPatch(patch): { container+: { patch: if std.isArray(v=patch) then patch else [patch] } },
    // **Note:** This function appends passed data to existing values
    withPatchMixin(patch): { container+: { patch+: if std.isArray(v=patch) then patch else [patch] } },
    // container port options must be enabled in the config section also https://kubernetes.io/docs/reference/generated/kubernetes-api/v1.24/#containerport-v1-core
    withPorts(ports): { container+: { ports: ports } },
    // container port options must be enabled in the config section also https://kubernetes.io/docs/reference/generated/kubernetes-api/v1.24/#containerport-v1-core
    //
    // **Note:** This function merges passed data with existing values
    withPortsMixin(ports): { container+: { ports+: ports } },
    withReadinessProbe(readinessProbe): { container+: { readinessProbe: readinessProbe } },
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { container+: { readinessProbe+: readinessProbe } },
    // container resources
    withResources(resources): { container+: { resources: resources } },
    // container resources
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { container+: { resources+: resources } },
    // probes are only applied when config.monitor is enabled scheme is set to HTTPS automatically when config.monitor.tls is enabled https://kubernetes.io/docs/reference/generated/kubernetes-api/v1.24/#probe-v1-core
    withStartupProbe(startupProbe): { container+: { startupProbe: startupProbe } },
    // probes are only applied when config.monitor is enabled scheme is set to HTTPS automatically when config.monitor.tls is enabled https://kubernetes.io/docs/reference/generated/kubernetes-api/v1.24/#probe-v1-core
    //
    // **Note:** This function merges passed data with existing values
    withStartupProbeMixin(startupProbe): { container+: { startupProbe+: startupProbe } },
  },
  global: {
    image: {
      // Transforms each element using the function f.
      mapPullSecretNames(f): { global+: { image+: { pullSecretNames: std.map(f, super.pullSecretNames) } } },
      // global image pull policy to use for all container images in the chart can be overridden by individual image pullPolicy
      withPullPolicy(pullPolicy): { global+: { image+: { pullPolicy: pullPolicy } } },
      // global list of secret names to use as image pull secrets for all pod specs in the chart secrets must exist in the same namespace https://kubernetes.io/docs/tasks/configure-pod-container/pull-image-private-registry/
      withPullSecretNames(pullSecretNames): { global+: { image+: { pullSecretNames: if std.isArray(v=pullSecretNames) then pullSecretNames else [pullSecretNames] } } },
      // global list of secret names to use as image pull secrets for all pod specs in the chart secrets must exist in the same namespace https://kubernetes.io/docs/tasks/configure-pod-container/pull-image-private-registry/
      //
      // **Note:** This function appends passed data to existing values
      withPullSecretNamesMixin(pullSecretNames): { global+: { image+: { pullSecretNames+: if std.isArray(v=pullSecretNames) then pullSecretNames else [pullSecretNames] } } },
      // global registry to use for all container images in the chart can be overridden by individual image registry
      withRegistry(registry): { global+: { image+: { registry: registry } } },
    },
    withImage(image): { global+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { global+: { image+: image } },
    // global labels will be applied to all resources deployed by the chart
    withLabels(labels): { global+: { labels: labels } },
    // global labels will be applied to all resources deployed by the chart
    //
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { global+: { labels+: labels } },
  },
  // headless service
  headlessService: {
    // Transforms each element using the function f.
    mapPatch(f): { headlessService+: { patch: std.map(f, super.patch) } },
    // merge or patch the headless service https://kubernetes.io/docs/reference/generated/kubernetes-api/v1.24/#service-v1-core
    withMerge(merge): { headlessService+: { merge: merge } },
    // merge or patch the headless service https://kubernetes.io/docs/reference/generated/kubernetes-api/v1.24/#service-v1-core
    //
    // **Note:** This function merges passed data with existing values
    withMergeMixin(merge): { headlessService+: { merge+: merge } },
    // defaults to "{{ include "nats.fullname" $ }}-headless"
    withName(name): { headlessService+: { name: name } },
    withPatch(patch): { headlessService+: { patch: if std.isArray(v=patch) then patch else [patch] } },
    // **Note:** This function appends passed data to existing values
    withPatchMixin(patch): { headlessService+: { patch+: if std.isArray(v=patch) then patch else [patch] } },
  },
  // Transforms each element using the function f.
  mapExtraResources(f): { extraResources: std.map(f, super.extraResources) },
  natsBox: {
    container: {
      image: {
        withDigest(digest): { natsBox+: { container+: { image+: { digest: digest } } } },
        withFullImageName(fullImageName): { natsBox+: { container+: { image+: { fullImageName: fullImageName } } } },
        withPullPolicy(pullPolicy): { natsBox+: { container+: { image+: { pullPolicy: pullPolicy } } } },
        withRegistry(registry): { natsBox+: { container+: { image+: { registry: registry } } } },
        // Default: `"natsio/nats-box"`
        withRepository(repository): { natsBox+: { container+: { image+: { repository: repository } } } },
        withResources(resources): { natsBox+: { container+: { image+: { resources: resources } } } },
        // **Note:** This function merges passed data with existing values
        withResourcesMixin(resources): { natsBox+: { container+: { image+: { resources+: resources } } } },
        // Default: `"0.20.2"`
        withTag(tag): { natsBox+: { container+: { image+: { tag: tag } } } },
      },
      // Transforms each element using the function f.
      mapPatch(f): { natsBox+: { container+: { patch: std.map(f, super.patch) } } },
      // env var map, see nats.env for an example
      withEnv(env): { natsBox+: { container+: { env: env } } },
      // env var map, see nats.env for an example
      //
      // **Note:** This function merges passed data with existing values
      withEnvMixin(env): { natsBox+: { container+: { env+: env } } },
      withImage(image): { natsBox+: { container+: { image: image } } },
      // **Note:** This function merges passed data with existing values
      withImageMixin(image): { natsBox+: { container+: { image+: image } } },
      // merge or patch the container https://kubernetes.io/docs/reference/generated/kubernetes-api/v1.24/#container-v1-core
      withMerge(merge): { natsBox+: { container+: { merge: merge } } },
      // merge or patch the container https://kubernetes.io/docs/reference/generated/kubernetes-api/v1.24/#container-v1-core
      //
      // **Note:** This function merges passed data with existing values
      withMergeMixin(merge): { natsBox+: { container+: { merge+: merge } } },
      withPatch(patch): { natsBox+: { container+: { patch: if std.isArray(v=patch) then patch else [patch] } } },
      // **Note:** This function appends passed data to existing values
      withPatchMixin(patch): { natsBox+: { container+: { patch+: if std.isArray(v=patch) then patch else [patch] } } },
    },
    // contents secret
    contentsSecret: {
      // Transforms each element using the function f.
      mapPatch(f): { natsBox+: { contentsSecret+: { patch: std.map(f, super.patch) } } },
      // merge or patch the contents secret https://kubernetes.io/docs/reference/generated/kubernetes-api/v1.24/#secret-v1-core
      withMerge(merge): { natsBox+: { contentsSecret+: { merge: merge } } },
      // merge or patch the contents secret https://kubernetes.io/docs/reference/generated/kubernetes-api/v1.24/#secret-v1-core
      //
      // **Note:** This function merges passed data with existing values
      withMergeMixin(merge): { natsBox+: { contentsSecret+: { merge+: merge } } },
      // defaults to "{{ include "nats.fullname" $ }}-box-contents"
      withName(name): { natsBox+: { contentsSecret+: { name: name } } },
      withPatch(patch): { natsBox+: { contentsSecret+: { patch: if std.isArray(v=patch) then patch else [patch] } } },
      // **Note:** This function appends passed data to existing values
      withPatchMixin(patch): { natsBox+: { contentsSecret+: { patch+: if std.isArray(v=patch) then patch else [patch] } } },
    },
    contexts: {
      default: {
        creds: {
          // set contents in order to create a secret with the creds file contents
          withContents(contents): { natsBox+: { contexts+: { default+: { creds+: { contents: contents } } } } },
          // defaults to /etc/nats-creds/<context-name>
          withDir(dir): { natsBox+: { contexts+: { default+: { creds+: { dir: dir } } } } },
          // Default: `"nats.creds"`
          withKey(key): { natsBox+: { contexts+: { default+: { creds+: { key: key } } } } },
          // set secretName in order to mount an existing secret to dir
          withSecretName(secretName): { natsBox+: { contexts+: { default+: { creds+: { secretName: secretName } } } } },
        },
        // Transforms each element using the function f.
        mapPatch(f): { natsBox+: { contexts+: { default+: { patch: std.map(f, super.patch) } } } },
        nkey: {
          // set contents in order to create a secret with the nkey file contents
          withContents(contents): { natsBox+: { contexts+: { default+: { nkey+: { contents: contents } } } } },
          // defaults to /etc/nats-nkeys/<context-name>
          withDir(dir): { natsBox+: { contexts+: { default+: { nkey+: { dir: dir } } } } },
          // Default: `"nats.nk"`
          withKey(key): { natsBox+: { contexts+: { default+: { nkey+: { key: key } } } } },
          // set secretName in order to mount an existing secret to dir
          withSecretName(secretName): { natsBox+: { contexts+: { default+: { nkey+: { secretName: secretName } } } } },
        },
        // used to connect with client certificates
        tls: {
          // Default: `"tls.crt"`
          withCert(cert): { natsBox+: { contexts+: { default+: { tls+: { cert: cert } } } } },
          // defaults to /etc/nats-certs/<context-name>
          withDir(dir): { natsBox+: { contexts+: { default+: { tls+: { dir: dir } } } } },
          // Default: `"tls.key"`
          withKey(key): { natsBox+: { contexts+: { default+: { tls+: { key: key } } } } },
          // set secretName in order to mount an existing secret to dir
          withSecretName(secretName): { natsBox+: { contexts+: { default+: { tls+: { secretName: secretName } } } } },
        },
        withCreds(creds): { natsBox+: { contexts+: { default+: { creds: creds } } } },
        // **Note:** This function merges passed data with existing values
        withCredsMixin(creds): { natsBox+: { contexts+: { default+: { creds+: creds } } } },
        // merge or patch the context https://docs.nats.io/using-nats/nats-tools/nats_cli#nats-contexts
        withMerge(merge): { natsBox+: { contexts+: { default+: { merge: merge } } } },
        // merge or patch the context https://docs.nats.io/using-nats/nats-tools/nats_cli#nats-contexts
        //
        // **Note:** This function merges passed data with existing values
        withMergeMixin(merge): { natsBox+: { contexts+: { default+: { merge+: merge } } } },
        withNkey(nkey): { natsBox+: { contexts+: { default+: { nkey: nkey } } } },
        // **Note:** This function merges passed data with existing values
        withNkeyMixin(nkey): { natsBox+: { contexts+: { default+: { nkey+: nkey } } } },
        withPatch(patch): { natsBox+: { contexts+: { default+: { patch: if std.isArray(v=patch) then patch else [patch] } } } },
        // **Note:** This function appends passed data to existing values
        withPatchMixin(patch): { natsBox+: { contexts+: { default+: { patch+: if std.isArray(v=patch) then patch else [patch] } } } },
        // used to connect with client certificates
        withTls(tls): { natsBox+: { contexts+: { default+: { tls: tls } } } },
        // used to connect with client certificates
        //
        // **Note:** This function merges passed data with existing values
        withTlsMixin(tls): { natsBox+: { contexts+: { default+: { tls+: tls } } } },
      },
      withDefault(default): { natsBox+: { contexts+: { default: default } } },
      // **Note:** This function merges passed data with existing values
      withDefaultMixin(default): { natsBox+: { contexts+: { default+: default } } },
    },
    // contexts secret
    contextsSecret: {
      // Transforms each element using the function f.
      mapPatch(f): { natsBox+: { contextsSecret+: { patch: std.map(f, super.patch) } } },
      // merge or patch the context secret https://kubernetes.io/docs/reference/generated/kubernetes-api/v1.24/#secret-v1-core
      withMerge(merge): { natsBox+: { contextsSecret+: { merge: merge } } },
      // merge or patch the context secret https://kubernetes.io/docs/reference/generated/kubernetes-api/v1.24/#secret-v1-core
      //
      // **Note:** This function merges passed data with existing values
      withMergeMixin(merge): { natsBox+: { contextsSecret+: { merge+: merge } } },
      // defaults to "{{ include "nats.fullname" $ }}-box-contexts"
      withName(name): { natsBox+: { contextsSecret+: { name: name } } },
      withPatch(patch): { natsBox+: { contextsSecret+: { patch: if std.isArray(v=patch) then patch else [patch] } } },
      // **Note:** This function appends passed data to existing values
      withPatchMixin(patch): { natsBox+: { contextsSecret+: { patch+: if std.isArray(v=patch) then patch else [patch] } } },
    },
    // deployment
    deployment: {
      // Transforms each element using the function f.
      mapPatch(f): { natsBox+: { deployment+: { patch: std.map(f, super.patch) } } },
      // merge or patch the deployment https://kubernetes.io/docs/reference/generated/kubernetes-api/v1.24/#deployment-v1-apps
      withMerge(merge): { natsBox+: { deployment+: { merge: merge } } },
      // merge or patch the deployment https://kubernetes.io/docs/reference/generated/kubernetes-api/v1.24/#deployment-v1-apps
      //
      // **Note:** This function merges passed data with existing values
      withMergeMixin(merge): { natsBox+: { deployment+: { merge+: merge } } },
      // defaults to "{{ include "nats.fullname" $ }}-box"
      withName(name): { natsBox+: { deployment+: { name: name } } },
      withPatch(patch): { natsBox+: { deployment+: { patch: if std.isArray(v=patch) then patch else [patch] } } },
      // **Note:** This function appends passed data to existing values
      withPatchMixin(patch): { natsBox+: { deployment+: { patch+: if std.isArray(v=patch) then patch else [patch] } } },
    },
    // deployment -> pod template
    podTemplate: {
      // Transforms each element using the function f.
      mapPatch(f): { natsBox+: { podTemplate+: { patch: std.map(f, super.patch) } } },
      // merge or patch the pod template https://kubernetes.io/docs/reference/generated/kubernetes-api/v1.24/#pod-v1-core
      withMerge(merge): { natsBox+: { podTemplate+: { merge: merge } } },
      // merge or patch the pod template https://kubernetes.io/docs/reference/generated/kubernetes-api/v1.24/#pod-v1-core
      //
      // **Note:** This function merges passed data with existing values
      withMergeMixin(merge): { natsBox+: { podTemplate+: { merge+: merge } } },
      withPatch(patch): { natsBox+: { podTemplate+: { patch: if std.isArray(v=patch) then patch else [patch] } } },
      // **Note:** This function appends passed data to existing values
      withPatchMixin(patch): { natsBox+: { podTemplate+: { patch+: if std.isArray(v=patch) then patch else [patch] } } },
    },
    // service account
    serviceAccount: {
      // Transforms each element using the function f.
      mapPatch(f): { natsBox+: { serviceAccount+: { patch: std.map(f, super.patch) } } },
      // Default: `false`
      withEnabled(enabled): { natsBox+: { serviceAccount+: { enabled: enabled } } },
      // merge or patch the service account https://kubernetes.io/docs/reference/generated/kubernetes-api/v1.24/#serviceaccount-v1-core
      withMerge(merge): { natsBox+: { serviceAccount+: { merge: merge } } },
      // merge or patch the service account https://kubernetes.io/docs/reference/generated/kubernetes-api/v1.24/#serviceaccount-v1-core
      //
      // **Note:** This function merges passed data with existing values
      withMergeMixin(merge): { natsBox+: { serviceAccount+: { merge+: merge } } },
      // defaults to "{{ include "nats.fullname" $ }}-box"
      withName(name): { natsBox+: { serviceAccount+: { name: name } } },
      withPatch(patch): { natsBox+: { serviceAccount+: { patch: if std.isArray(v=patch) then patch else [patch] } } },
      // **Note:** This function appends passed data to existing values
      withPatchMixin(patch): { natsBox+: { serviceAccount+: { patch+: if std.isArray(v=patch) then patch else [patch] } } },
    },
    withContainer(container): { natsBox+: { container: container } },
    // **Note:** This function merges passed data with existing values
    withContainerMixin(container): { natsBox+: { container+: container } },
    // contents secret
    withContentsSecret(contentsSecret): { natsBox+: { contentsSecret: contentsSecret } },
    // contents secret
    //
    // **Note:** This function merges passed data with existing values
    withContentsSecretMixin(contentsSecret): { natsBox+: { contentsSecret+: contentsSecret } },
    withContexts(contexts): { natsBox+: { contexts: contexts } },
    // **Note:** This function merges passed data with existing values
    withContextsMixin(contexts): { natsBox+: { contexts+: contexts } },
    // contexts secret
    withContextsSecret(contextsSecret): { natsBox+: { contextsSecret: contextsSecret } },
    // contexts secret
    //
    // **Note:** This function merges passed data with existing values
    withContextsSecretMixin(contextsSecret): { natsBox+: { contextsSecret+: contextsSecret } },
    // name of context to select by default
    //
    // Default: `"default"`
    withDefaultContextName(defaultContextName): { natsBox+: { defaultContextName: defaultContextName } },
    // deployment
    withDeployment(deployment): { natsBox+: { deployment: deployment } },
    // deployment
    //
    // **Note:** This function merges passed data with existing values
    withDeploymentMixin(deployment): { natsBox+: { deployment+: deployment } },
    // Default: `true`
    withEnabled(enabled): { natsBox+: { enabled: enabled } },
    // deployment -> pod template
    withPodTemplate(podTemplate): { natsBox+: { podTemplate: podTemplate } },
    // deployment -> pod template
    //
    // **Note:** This function merges passed data with existing values
    withPodTemplateMixin(podTemplate): { natsBox+: { podTemplate+: podTemplate } },
    // service account
    withServiceAccount(serviceAccount): { natsBox+: { serviceAccount: serviceAccount } },
    // service account
    //
    // **Note:** This function merges passed data with existing values
    withServiceAccountMixin(serviceAccount): { natsBox+: { serviceAccount+: serviceAccount } },
  },
  // pod disruption budget
  podDisruptionBudget: {
    // Transforms each element using the function f.
    mapPatch(f): { podDisruptionBudget+: { patch: std.map(f, super.patch) } },
    // Default: `true`
    withEnabled(enabled): { podDisruptionBudget+: { enabled: enabled } },
    // merge or patch the pod disruption budget https://kubernetes.io/docs/reference/generated/kubernetes-api/v1.24/#poddisruptionbudget-v1-policy
    withMerge(merge): { podDisruptionBudget+: { merge: merge } },
    // merge or patch the pod disruption budget https://kubernetes.io/docs/reference/generated/kubernetes-api/v1.24/#poddisruptionbudget-v1-policy
    //
    // **Note:** This function merges passed data with existing values
    withMergeMixin(merge): { podDisruptionBudget+: { merge+: merge } },
    // defaults to "{{ include "nats.fullname" $ }}"
    withName(name): { podDisruptionBudget+: { name: name } },
    withPatch(patch): { podDisruptionBudget+: { patch: if std.isArray(v=patch) then patch else [patch] } },
    // **Note:** This function appends passed data to existing values
    withPatchMixin(patch): { podDisruptionBudget+: { patch+: if std.isArray(v=patch) then patch else [patch] } },
  },
  // stateful set -> pod template
  podTemplate: {
    // Transforms each element using the function f.
    mapPatch(f): { podTemplate+: { patch: std.map(f, super.patch) } },
    // adds a hash of the ConfigMap as a pod annotation this will cause the StatefulSet to roll when the ConfigMap is updated set to true to force pod rollouts on config changes instead of using the reloader for hot updates
    //
    // Default: `false`
    withConfigChecksumAnnotation(configChecksumAnnotation): { podTemplate+: { configChecksumAnnotation: configChecksumAnnotation } },
    // merge or patch the pod template https://kubernetes.io/docs/reference/generated/kubernetes-api/v1.24/#pod-v1-core
    withMerge(merge): { podTemplate+: { merge: merge } },
    // merge or patch the pod template https://kubernetes.io/docs/reference/generated/kubernetes-api/v1.24/#pod-v1-core
    //
    // **Note:** This function merges passed data with existing values
    withMergeMixin(merge): { podTemplate+: { merge+: merge } },
    withPatch(patch): { podTemplate+: { patch: if std.isArray(v=patch) then patch else [patch] } },
    // **Note:** This function appends passed data to existing values
    withPatchMixin(patch): { podTemplate+: { patch+: if std.isArray(v=patch) then patch else [patch] } },
    // how long to wait for graceful shutdown should be at least config.lameDuckGracePeriod + config.lameDuckDuration + 20s shutdown overhead
    //
    // Default: `60`
    withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { podTemplate+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } },
    withTopologySpreadConstraints(topologySpreadConstraints): { podTemplate+: { topologySpreadConstraints: topologySpreadConstraints } },
    // **Note:** This function merges passed data with existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { podTemplate+: { topologySpreadConstraints+: topologySpreadConstraints } },
  },
  // config.monitor must be enabled
  promExporter: {
    image: {
      withDigest(digest): { promExporter+: { image+: { digest: digest } } },
      withFullImageName(fullImageName): { promExporter+: { image+: { fullImageName: fullImageName } } },
      withPullPolicy(pullPolicy): { promExporter+: { image+: { pullPolicy: pullPolicy } } },
      withRegistry(registry): { promExporter+: { image+: { registry: registry } } },
      // Default: `"natsio/prometheus-nats-exporter"`
      withRepository(repository): { promExporter+: { image+: { repository: repository } } },
      // Default: `"0.20.3"`
      withTag(tag): { promExporter+: { image+: { tag: tag } } },
    },
    // Transforms each element using the function f.
    mapPatch(f): { promExporter+: { patch: std.map(f, super.patch) } },
    podMonitor: {
      // Transforms each element using the function f.
      mapPatch(f): { promExporter+: { podMonitor+: { patch: std.map(f, super.patch) } } },
      // Default: `false`
      withEnabled(enabled): { promExporter+: { podMonitor+: { enabled: enabled } } },
      // merge or patch the pod monitor https://prometheus-operator.dev/docs/api-reference/api/#monitoring.coreos.com/v1.PodMonitor
      withMerge(merge): { promExporter+: { podMonitor+: { merge: merge } } },
      // merge or patch the pod monitor https://prometheus-operator.dev/docs/api-reference/api/#monitoring.coreos.com/v1.PodMonitor
      //
      // **Note:** This function merges passed data with existing values
      withMergeMixin(merge): { promExporter+: { podMonitor+: { merge+: merge } } },
      // defaults to "{{ include "nats.fullname" $ }}"
      withName(name): { promExporter+: { podMonitor+: { name: name } } },
      withPatch(patch): { promExporter+: { podMonitor+: { patch: if std.isArray(v=patch) then patch else [patch] } } },
      // **Note:** This function appends passed data to existing values
      withPatchMixin(patch): { promExporter+: { podMonitor+: { patch+: if std.isArray(v=patch) then patch else [patch] } } },
    },
    // Default: `false`
    withEnabled(enabled): { promExporter+: { enabled: enabled } },
    // env var map, see nats.env for an example
    withEnv(env): { promExporter+: { env: env } },
    // env var map, see nats.env for an example
    //
    // **Note:** This function merges passed data with existing values
    withEnvMixin(env): { promExporter+: { env+: env } },
    withImage(image): { promExporter+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { promExporter+: { image+: image } },
    // merge or patch the container https://kubernetes.io/docs/reference/generated/kubernetes-api/v1.24/#container-v1-core
    withMerge(merge): { promExporter+: { merge: merge } },
    // merge or patch the container https://kubernetes.io/docs/reference/generated/kubernetes-api/v1.24/#container-v1-core
    //
    // **Note:** This function merges passed data with existing values
    withMergeMixin(merge): { promExporter+: { merge+: merge } },
    // if config.monitor.tls.enabled is set to true, monitorDomain must be set to the common name or a SAN used in the tls certificate
    //
    // Default: `"localhost"`
    withMonitorDomain(monitorDomain): { promExporter+: { monitorDomain: monitorDomain } },
    withPatch(patch): { promExporter+: { patch: if std.isArray(v=patch) then patch else [patch] } },
    // **Note:** This function appends passed data to existing values
    withPatchMixin(patch): { promExporter+: { patch+: if std.isArray(v=patch) then patch else [patch] } },
    withPodMonitor(podMonitor): { promExporter+: { podMonitor: podMonitor } },
    // **Note:** This function merges passed data with existing values
    withPodMonitorMixin(podMonitor): { promExporter+: { podMonitor+: podMonitor } },
    // Default: `7777`
    withPort(port): { promExporter+: { port: port } },
  },
  reloader: {
    image: {
      withDigest(digest): { reloader+: { image+: { digest: digest } } },
      withFullImageName(fullImageName): { reloader+: { image+: { fullImageName: fullImageName } } },
      withPullPolicy(pullPolicy): { reloader+: { image+: { pullPolicy: pullPolicy } } },
      withRegistry(registry): { reloader+: { image+: { registry: registry } } },
      // Default: `"natsio/nats-server-config-reloader"`
      withRepository(repository): { reloader+: { image+: { repository: repository } } },
      // Default: `"0.25.0"`
      withTag(tag): { reloader+: { image+: { tag: tag } } },
    },
    // Transforms each element using the function f.
    mapNatsVolumeMountPrefixes(f): { reloader+: { natsVolumeMountPrefixes: std.map(f, super.natsVolumeMountPrefixes) } },
    // Transforms each element using the function f.
    mapPatch(f): { reloader+: { patch: std.map(f, super.patch) } },
    // Default: `true`
    withEnabled(enabled): { reloader+: { enabled: enabled } },
    // env var map, see nats.env for an example
    withEnv(env): { reloader+: { env: env } },
    // env var map, see nats.env for an example
    //
    // **Note:** This function merges passed data with existing values
    withEnvMixin(env): { reloader+: { env+: env } },
    withImage(image): { reloader+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { reloader+: { image+: image } },
    // merge or patch the container https://kubernetes.io/docs/reference/generated/kubernetes-api/v1.24/#container-v1-core
    withMerge(merge): { reloader+: { merge: merge } },
    // merge or patch the container https://kubernetes.io/docs/reference/generated/kubernetes-api/v1.24/#container-v1-core
    //
    // **Note:** This function merges passed data with existing values
    withMergeMixin(merge): { reloader+: { merge+: merge } },
    // all nats container volume mounts with the following prefixes will be mounted into the reloader container
    withNatsVolumeMountPrefixes(natsVolumeMountPrefixes): { reloader+: { natsVolumeMountPrefixes: if std.isArray(v=natsVolumeMountPrefixes) then natsVolumeMountPrefixes else [natsVolumeMountPrefixes] } },
    // all nats container volume mounts with the following prefixes will be mounted into the reloader container
    //
    // **Note:** This function appends passed data to existing values
    withNatsVolumeMountPrefixesMixin(natsVolumeMountPrefixes): { reloader+: { natsVolumeMountPrefixes+: if std.isArray(v=natsVolumeMountPrefixes) then natsVolumeMountPrefixes else [natsVolumeMountPrefixes] } },
    withPatch(patch): { reloader+: { patch: if std.isArray(v=patch) then patch else [patch] } },
    // **Note:** This function appends passed data to existing values
    withPatchMixin(patch): { reloader+: { patch+: if std.isArray(v=patch) then patch else [patch] } },
  },
  service: {
    // Transforms each element using the function f.
    mapPatch(f): { service+: { patch: std.map(f, super.patch) } },
    // service port options additional boolean field enable to control whether port is exposed in the service must be enabled in the config section also https://kubernetes.io/docs/reference/generated/kubernetes-api/v1.24/#serviceport-v1-core
    ports: {
      cluster: {
        // Default: `false`
        withEnabled(enabled): { service+: { ports+: { cluster+: { enabled: enabled } } } },
      },
      gateway: {
        // Default: `false`
        withEnabled(enabled): { service+: { ports+: { gateway+: { enabled: enabled } } } },
      },
      leafnodes: {
        // Default: `true`
        withEnabled(enabled): { service+: { ports+: { leafnodes+: { enabled: enabled } } } },
      },
      monitor: {
        // Default: `false`
        withEnabled(enabled): { service+: { ports+: { monitor+: { enabled: enabled } } } },
      },
      mqtt: {
        // Default: `true`
        withEnabled(enabled): { service+: { ports+: { mqtt+: { enabled: enabled } } } },
      },
      nats: {
        // Default: `true`
        withEnabled(enabled): { service+: { ports+: { nats+: { enabled: enabled } } } },
      },
      profiling: {
        // Default: `false`
        withEnabled(enabled): { service+: { ports+: { profiling+: { enabled: enabled } } } },
      },
      websocket: {
        // Default: `true`
        withEnabled(enabled): { service+: { ports+: { websocket+: { enabled: enabled } } } },
      },
      withCluster(cluster): { service+: { ports+: { cluster: cluster } } },
      // **Note:** This function merges passed data with existing values
      withClusterMixin(cluster): { service+: { ports+: { cluster+: cluster } } },
      withGateway(gateway): { service+: { ports+: { gateway: gateway } } },
      // **Note:** This function merges passed data with existing values
      withGatewayMixin(gateway): { service+: { ports+: { gateway+: gateway } } },
      withLeafnodes(leafnodes): { service+: { ports+: { leafnodes: leafnodes } } },
      // **Note:** This function merges passed data with existing values
      withLeafnodesMixin(leafnodes): { service+: { ports+: { leafnodes+: leafnodes } } },
      withMonitor(monitor): { service+: { ports+: { monitor: monitor } } },
      // **Note:** This function merges passed data with existing values
      withMonitorMixin(monitor): { service+: { ports+: { monitor+: monitor } } },
      withMqtt(mqtt): { service+: { ports+: { mqtt: mqtt } } },
      // **Note:** This function merges passed data with existing values
      withMqttMixin(mqtt): { service+: { ports+: { mqtt+: mqtt } } },
      withNats(nats): { service+: { ports+: { nats: nats } } },
      // **Note:** This function merges passed data with existing values
      withNatsMixin(nats): { service+: { ports+: { nats+: nats } } },
      withProfiling(profiling): { service+: { ports+: { profiling: profiling } } },
      // **Note:** This function merges passed data with existing values
      withProfilingMixin(profiling): { service+: { ports+: { profiling+: profiling } } },
      withWebsocket(websocket): { service+: { ports+: { websocket: websocket } } },
      // **Note:** This function merges passed data with existing values
      withWebsocketMixin(websocket): { service+: { ports+: { websocket+: websocket } } },
    },
    // Default: `true`
    withEnabled(enabled): { service+: { enabled: enabled } },
    // merge or patch the service https://kubernetes.io/docs/reference/generated/kubernetes-api/v1.24/#service-v1-core
    withMerge(merge): { service+: { merge: merge } },
    // merge or patch the service https://kubernetes.io/docs/reference/generated/kubernetes-api/v1.24/#service-v1-core
    //
    // **Note:** This function merges passed data with existing values
    withMergeMixin(merge): { service+: { merge+: merge } },
    // defaults to "{{ include "nats.fullname" $ }}"
    withName(name): { service+: { name: name } },
    withPatch(patch): { service+: { patch: if std.isArray(v=patch) then patch else [patch] } },
    // **Note:** This function appends passed data to existing values
    withPatchMixin(patch): { service+: { patch+: if std.isArray(v=patch) then patch else [patch] } },
    // service port options additional boolean field enable to control whether port is exposed in the service must be enabled in the config section also https://kubernetes.io/docs/reference/generated/kubernetes-api/v1.24/#serviceport-v1-core
    withPorts(ports): { service+: { ports: ports } },
    // service port options additional boolean field enable to control whether port is exposed in the service must be enabled in the config section also https://kubernetes.io/docs/reference/generated/kubernetes-api/v1.24/#serviceport-v1-core
    //
    // **Note:** This function merges passed data with existing values
    withPortsMixin(ports): { service+: { ports+: ports } },
  },
  // service account
  serviceAccount: {
    // Transforms each element using the function f.
    mapPatch(f): { serviceAccount+: { patch: std.map(f, super.patch) } },
    // Default: `false`
    withEnabled(enabled): { serviceAccount+: { enabled: enabled } },
    // merge or patch the service account https://kubernetes.io/docs/reference/generated/kubernetes-api/v1.24/#serviceaccount-v1-core
    withMerge(merge): { serviceAccount+: { merge: merge } },
    // merge or patch the service account https://kubernetes.io/docs/reference/generated/kubernetes-api/v1.24/#serviceaccount-v1-core
    //
    // **Note:** This function merges passed data with existing values
    withMergeMixin(merge): { serviceAccount+: { merge+: merge } },
    // defaults to "{{ include "nats.fullname" $ }}"
    withName(name): { serviceAccount+: { name: name } },
    withPatch(patch): { serviceAccount+: { patch: if std.isArray(v=patch) then patch else [patch] } },
    // **Note:** This function appends passed data to existing values
    withPatchMixin(patch): { serviceAccount+: { patch+: if std.isArray(v=patch) then patch else [patch] } },
  },
  // stateful set
  statefulSet: {
    // Transforms each element using the function f.
    mapPatch(f): { statefulSet+: { patch: std.map(f, super.patch) } },
    // merge or patch the stateful set https://kubernetes.io/docs/reference/generated/kubernetes-api/v1.24/#statefulset-v1-apps
    withMerge(merge): { statefulSet+: { merge: merge } },
    // merge or patch the stateful set https://kubernetes.io/docs/reference/generated/kubernetes-api/v1.24/#statefulset-v1-apps
    //
    // **Note:** This function merges passed data with existing values
    withMergeMixin(merge): { statefulSet+: { merge+: merge } },
    // defaults to "{{ include "nats.fullname" $ }}"
    withName(name): { statefulSet+: { name: name } },
    withPatch(patch): { statefulSet+: { patch: if std.isArray(v=patch) then patch else [patch] } },
    // **Note:** This function appends passed data to existing values
    withPatchMixin(patch): { statefulSet+: { patch+: if std.isArray(v=patch) then patch else [patch] } },
  },
  // reference a common CA Certificate or Bundle in all nats config `tls` blocks and nats-box contexts
  tlsCA: {
    // set configMapName in order to mount an existing configMap to dir
    withConfigMapName(configMapName): { tlsCA+: { configMapName: configMapName } },
    // directory to mount the configMap or secret to
    //
    // Default: `"/etc/nats-ca-cert"`
    withDir(dir): { tlsCA+: { dir: dir } },
    // Default: `false`
    withEnabled(enabled): { tlsCA+: { enabled: enabled } },
    // key in the configMap or secret that contains the CA Certificate or Bundle
    //
    // Default: `"ca.crt"`
    withKey(key): { tlsCA+: { key: key } },
    // set secretName in order to mount an existing secretName to dir
    withSecretName(secretName): { tlsCA+: { secretName: secretName } },
  },
  withConfig(config): { config: config },
  // config map
  withConfigMap(configMap): { configMap: configMap },
  // config map
  //
  // **Note:** This function merges passed data with existing values
  withConfigMapMixin(configMap): { configMap+: configMap },
  // **Note:** This function merges passed data with existing values
  withConfigMixin(config): { config+: config },
  withContainer(container): { container: container },
  // **Note:** This function merges passed data with existing values
  withContainerMixin(container): { container+: container },
  withExtraResources(extraResources): { extraResources: if std.isArray(v=extraResources) then extraResources else [extraResources] },
  // **Note:** This function appends passed data to existing values
  withExtraResourcesMixin(extraResources): { extraResources+: if std.isArray(v=extraResources) then extraResources else [extraResources] },
  // override full name of the chart+release
  withFullnameOverride(fullnameOverride): { fullnameOverride: fullnameOverride },
  withGlobal(global): { global: global },
  // **Note:** This function merges passed data with existing values
  withGlobalMixin(global): { global+: global },
  // headless service
  withHeadlessService(headlessService): { headlessService: headlessService },
  // headless service
  //
  // **Note:** This function merges passed data with existing values
  withHeadlessServiceMixin(headlessService): { headlessService+: headlessService },
  // override name of the chart
  withNameOverride(nameOverride): { nameOverride: nameOverride },
  // override the namespace that resources are installed into
  withNamespaceOverride(namespaceOverride): { namespaceOverride: namespaceOverride },
  withNatsBox(natsBox): { natsBox: natsBox },
  // **Note:** This function merges passed data with existing values
  withNatsBoxMixin(natsBox): { natsBox+: natsBox },
  // pod disruption budget
  withPodDisruptionBudget(podDisruptionBudget): { podDisruptionBudget: podDisruptionBudget },
  // pod disruption budget
  //
  // **Note:** This function merges passed data with existing values
  withPodDisruptionBudgetMixin(podDisruptionBudget): { podDisruptionBudget+: podDisruptionBudget },
  // stateful set -> pod template
  withPodTemplate(podTemplate): { podTemplate: podTemplate },
  // stateful set -> pod template
  //
  // **Note:** This function merges passed data with existing values
  withPodTemplateMixin(podTemplate): { podTemplate+: podTemplate },
  // config.monitor must be enabled
  withPromExporter(promExporter): { promExporter: promExporter },
  // config.monitor must be enabled
  //
  // **Note:** This function merges passed data with existing values
  withPromExporterMixin(promExporter): { promExporter+: promExporter },
  withReloader(reloader): { reloader: reloader },
  // **Note:** This function merges passed data with existing values
  withReloaderMixin(reloader): { reloader+: reloader },
  withService(service): { service: service },
  // service account
  withServiceAccount(serviceAccount): { serviceAccount: serviceAccount },
  // service account
  //
  // **Note:** This function merges passed data with existing values
  withServiceAccountMixin(serviceAccount): { serviceAccount+: serviceAccount },
  // **Note:** This function merges passed data with existing values
  withServiceMixin(service): { service+: service },
  // stateful set
  withStatefulSet(statefulSet): { statefulSet: statefulSet },
  // stateful set
  //
  // **Note:** This function merges passed data with existing values
  withStatefulSetMixin(statefulSet): { statefulSet+: statefulSet },
  // reference a common CA Certificate or Bundle in all nats config `tls` blocks and nats-box contexts
  withTlsCA(tlsCA): { tlsCA: tlsCA },
  // reference a common CA Certificate or Bundle in all nats config `tls` blocks and nats-box contexts
  //
  // **Note:** This function merges passed data with existing values
  withTlsCAMixin(tlsCA): { tlsCA+: tlsCA },
}
