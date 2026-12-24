package com.example.ecomadmin.auth.controller;

import com.example.ecomadmin.auth.JwtUtil;
import com.example.ecomadmin.auth.entity.UserEntity;
import com.example.ecomadmin.auth.repo.UserRepository;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.Map;

@RestController
@RequestMapping("/api/auth")
public class AuthController {
  private final UserRepository userRepo;
  private final JwtUtil jwtUtil;
  private final BCryptPasswordEncoder encoder = new BCryptPasswordEncoder();

  public AuthController(UserRepository userRepo, JwtUtil jwtUtil) {
    this.userRepo = userRepo;
    this.jwtUtil = jwtUtil;

    userRepo.findByUsername("admin").orElseGet(() -> {
      UserEntity u = new UserEntity();
      u.setUsername("admin");
      u.setPasswordHash(encoder.encode("admin123"));
      return userRepo.save(u);
    });
  }

  @PostMapping("/login")
  public Map<String, Object> login(@RequestBody Map<String, String> body) {
    String username = body.get("username");
    String password = body.get("password");

    UserEntity u = userRepo.findByUsername(username).orElseThrow(() -> new RuntimeException("user not found"));
    if (!encoder.matches(password, u.getPasswordHash())) {
      throw new RuntimeException("bad password");
    }

    String token = jwtUtil.genToken(username);
    Map<String, Object> resp = new HashMap<>();
    resp.put("token", token);
    resp.put("username", username);
    return resp;
  }
}