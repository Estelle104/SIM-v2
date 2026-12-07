package org.example.sim.config.security.models;

import com.fasterxml.jackson.annotation.JsonIgnore;
import org.example.sim.models.UserEntity;
import org.springframework.security.core.GrantedAuthority;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.core.userdetails.UserDetails;

import java.util.Collection;
import java.util.List;
import java.util.stream.Collectors;
import java.util.stream.Stream;

public class UserInfoDetails implements UserDetails {

  private final String username; // Changed from 'name' to 'username' for clarity
  private final String password;
  private final String email;
  private final Integer idMembre;
  private final List<GrantedAuthority> authorities;

  public UserInfoDetails(UserEntity user) {
    this.username = user.getName(); // Assuming 'name' is used as 'username'
    this.password = user.getPassword();
    this.email = user.getEmail();
    this.idMembre = user.getIdMembre() != null ? user.getIdMembre().getId() : null;
    this.authorities = Stream.of(user.getIdRoleEntity().getName().split(","))
    .map(SimpleGrantedAuthority::new)
    .collect(Collectors.toList());
  }

  @Override
  public Collection<? extends GrantedAuthority> getAuthorities() {
    return authorities;
  }

  @JsonIgnore
  @Override
  public String getPassword() {
    return password;
  }

  @Override
  public String getUsername() {
    return username;
  }

  @Override
  public boolean isAccountNonExpired() {
    return true; // Implement your logic if you need this
  }

  @Override
  public boolean isAccountNonLocked() {
    return true; // Implement your logic if you need this
  }

  @Override
  public boolean isCredentialsNonExpired() {
    return true; // Implement your logic if you need this
  }

  @Override
  public boolean isEnabled() {
    return true; // Implement your logic if you need this
  }

  public String getEmail() {
    return email;
  }

  public Integer getIdMembre() {
    return idMembre;
  }
}
