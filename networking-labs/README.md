# Networking Labs

Hands-on exercises for networking concepts relevant to cloud-native environments.

## Learning Roadmap

| Area                                 | Topics                                      |
|--------------------------------------|---------------------------------------------|
| [tcp-ip/](tcp-ip/)                   | TCP/IP, OSI model, ports, sockets           |
| [dns/](dns/)                         | DNS resolution, CoreDNS, Kubernetes DNS     |
| [load-balancing/](load-balancing/)   | Layer 4 and Layer 7 load balancing          |
| [ingress/](ingress/)                 | Kubernetes Ingress, Ingress controllers     |
| [gateway-api/](gateway-api/)         | Gateway API, HTTPRoute, GatewayClass        |
| [cni/](cni/)                         | CNI plugins, Calico, Cilium, Flannel        |
| [service-mesh/](service-mesh/)       | Istio, Linkerd, Envoy                       |
| [troubleshooting/](troubleshooting/) | Debugging network issues                    |

## Networking Concepts

### TCP/IP

- IP addressing (IPv4 and IPv6)
- Subnets and CIDR notation
- TCP handshake and connection states
- UDP

### Ports and Sockets

```bash
# List listening ports
ss -tlnp        # TCP listening
ss -ulnp        # UDP listening
netstat -tlnp   # Legacy alternative
```

### DNS

```bash
# DNS lookup
dig example.com
nslookup example.com
dig @8.8.8.8 example.com

# Kubernetes DNS
dig web-svc.default.svc.cluster.local
nslookup web-svc.mynamespace.svc.cluster.local
```

### HTTP and HTTPS

```bash
curl -v http://host
curl -k https://host                # Skip TLS verification
curl -H "Host: example.com" http://ip  # Custom Host header
curl -I http://host                 # Headers only
wget -qO- http://host               # Simple GET
```

### Proxies

```bash
export HTTP_PROXY=http://proxy:3128
export HTTPS_PROXY=http://proxy:3128
export NO_PROXY=localhost,127.0.0.1,10.0.0.0/8
```

### Load Balancers

- Layer 4 (TCP/UDP): routes based on IP and port
- Layer 7 (HTTP): routes based on URL path, headers, etc.

### Kubernetes Services

```bash
kubectl get service -n <namespace>
kubectl get endpoints -n <namespace>
kubectl describe service <name> -n <namespace>
```

### Ingress

```bash
kubectl get ingress -n <namespace>
kubectl describe ingress <name> -n <namespace>
```

### Gateway API

```bash
kubectl get gateway -n <namespace>
kubectl get httproute -n <namespace>
```

### CNI

The Container Network Interface (CNI) provides networking for containers:

- **Flannel**: simple overlay network
- **Calico**: network policy enforcement, BGP
- **Cilium**: eBPF-based, advanced observability and security
- **Weave Net**: peer-to-peer network

### Service Mesh

A service mesh provides:
- Mutual TLS (mTLS) between services
- Traffic management (retries, circuit breaking)
- Observability (distributed tracing, metrics)

Popular implementations: Istio, Linkerd, Consul Connect

### Troubleshooting Tools

```bash
ip addr                         # Network interfaces
ip route                        # Routing table
ss -tlnp                        # Listening ports
tcpdump -i eth0 port 80         # Capture traffic
curl -v http://host              # HTTP test
dig hostname                     # DNS lookup
traceroute hostname              # Route tracing
kubectl get endpoints            # Service endpoints
kubectl exec <pod> -- nslookup  # DNS from inside Pod
kubectl port-forward             # Port forward to local machine
```

> **Note:** Not all tools are available in every container image.
> Use a debug Pod with a full toolset when needed:
> `kubectl run debug --image=nicolaka/netshoot --rm -it --restart=Never -- bash`
