package main

import (
	"context"
	"flag"
	"fmt"
	"os"
	"path/filepath"
	"text/tabwriter"

	metav1 "k8s.io/apimachinery/pkg/apis/meta/v1"
	"k8s.io/client-go/kubernetes"
	"k8s.io/client-go/tools/clientcmd"
	"k8s.io/client-go/util/homedir"
)

func main() {
	var (
		kubeconfig string
		namespace  string
	)

	defaultKubeconfig := ""
	if home := homedir.HomeDir(); home != "" {
		defaultKubeconfig = filepath.Join(home, ".kube", "config")
	}

	flag.StringVar(&kubeconfig, "kubeconfig", defaultKubeconfig, "path to kubeconfig file")
	flag.StringVar(&namespace, "namespace", "default", "namespace to list pods from (empty string lists all namespaces)")
	flag.Parse()

	config, err := clientcmd.BuildConfigFromFlags("", kubeconfig)
	if err != nil {
		fmt.Fprintf(os.Stderr, "error building kubeconfig: %v\n", err)
		os.Exit(1)
	}

	clientset, err := kubernetes.NewForConfig(config)
	if err != nil {
		fmt.Fprintf(os.Stderr, "error creating Kubernetes client: %v\n", err)
		os.Exit(1)
	}

	pods, err := clientset.CoreV1().Pods(namespace).List(context.Background(), metav1.ListOptions{})
	if err != nil {
		fmt.Fprintf(os.Stderr, "error listing pods: %v\n", err)
		os.Exit(1)
	}

	if len(pods.Items) == 0 {
		if namespace == "" {
			fmt.Println("No pods found in any namespace.")
		} else {
			fmt.Printf("No pods found in namespace %q.\n", namespace)
		}
		return
	}

	w := tabwriter.NewWriter(os.Stdout, 0, 0, 3, ' ', 0)
	fmt.Fprintln(w, "NAMESPACE\tNAME\tPHASE\tNODE")
	for _, pod := range pods.Items {
		fmt.Fprintf(w, "%s\t%s\t%s\t%s\n",
			pod.Namespace,
			pod.Name,
			string(pod.Status.Phase),
			pod.Spec.NodeName,
		)
	}
	w.Flush()
}
