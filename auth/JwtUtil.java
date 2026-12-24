package com.example.ecomadmin.auth;

import io.jsonwebtoken.Jwts;
import io.jsonwebtoken.SignatureAlgorithm;
import io.jsonwebtoken.security.Keys;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Component;

import java.security.Key;
import java.util.Date;

@Component
public class JwtUtil {
  private final Key key;
  private final long expireMs;

  public JwtUtil(
      @Value("${ecom.jwt.secret}") String secret,
      @Value("${ecom.jwt.expire-ms}") long expireMs
  ) {
    this.key = Keys.hmacShaKeyFor(secret.getBytes());
    this.expireMs = expireMs;
  }

  public String genToken(String username) {
    long now = System.currentTimeMillis();
    return Jwts.builder()
        .setSubject(username)
        .setIssuedAt(new Date(now))
        .setExpiration(new Date(now + expireMs))
        .signWith(key, SignatureAlgorithm.HS256)
        .compact();
  }

  public String parseUsername(String token) {
    return Jwts.parserBuilder().setSigningKey(key).build()
        .parseClaimsJws(token)
        .getBody()
        .getSubject();
  }
}