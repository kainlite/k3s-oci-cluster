locals {
  public_lb_ip = [for interface in oci_network_load_balancer_network_load_balancer.k3s_public_lb.ip_addresses : interface.ip_address if interface.is_public == true]

  # Ingress (80/443) normally terminates on the worker pool. With no workers the
  # server pool carries it instead, otherwise the public LB would have no backends.
  ingress_on_workers = var.k3s_worker_pool_size > 0

  ingress_backend_count = local.ingress_on_workers ? var.k3s_worker_pool_size : var.k3s_server_pool_size

  ingress_backend_instances = local.ingress_on_workers ? data.oci_core_instance_pool_instances.k3s_workers_instances.instances : data.oci_core_instance_pool_instances.k3s_servers_instances.instances
}
