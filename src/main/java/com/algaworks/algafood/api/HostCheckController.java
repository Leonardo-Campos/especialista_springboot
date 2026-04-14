package com.algaworks.algafood.api;

import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

import java.net.InetAddress;
import java.net.UnknownHostException;

@RestController
public class HostCheckController {

    @PreAuthorize("hasAuthority('SCOPE_READ') and isAuthenticated()")
    @GetMapping("/hostcheck")
    public String checkHost() throws UnknownHostException {
        return InetAddress.getLocalHost().getHostAddress() +
                " - " + InetAddress.getLocalHost().getHostName();
    }
}
