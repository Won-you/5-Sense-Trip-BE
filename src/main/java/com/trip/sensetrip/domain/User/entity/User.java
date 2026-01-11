package com.trip.sensetrip.domain.User.entity;

import com.trip.sensetrip.common.enums.UserRoleType;
import com.trip.sensetrip.common.enums.UserStatus;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import java.math.BigInteger;
import java.time.LocalDateTime;
import lombok.AccessLevel;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import lombok.experimental.FieldDefaults;
import org.hibernate.annotations.CreationTimestamp;
import org.hibernate.annotations.DynamicInsert;
import org.hibernate.annotations.DynamicUpdate;
import org.hibernate.annotations.UpdateTimestamp;

@Entity
@Table
@NoArgsConstructor(access = AccessLevel.PROTECTED)
@AllArgsConstructor(access = AccessLevel.PRIVATE)
@Getter
@Builder
@DynamicInsert
@DynamicUpdate
@FieldDefaults(level = AccessLevel.PRIVATE)
public class User {

  @Id
  @GeneratedValue(strategy = GenerationType.SEQUENCE)
  BigInteger account_id;

  @Column(nullable = false, unique = true)
  String login_id;

  @Column(nullable = false)
  String password;

  @Setter
  @Column(nullable = false, unique = true)
  String email;

  @Setter
  @Column(nullable = false)
  String name;


  @Enumerated(EnumType.STRING)
  @Column(nullable = false)
  UserRoleType role;

  @Enumerated(EnumType.STRING) /// ENUM 사용 시
  @Column(nullable = false)
  UserStatus status;

  @CreationTimestamp
  LocalDateTime created_at;

  @UpdateTimestamp
  LocalDateTime updated_at;

  public void setLogin_id(String login_id) {
    this.login_id = login_id;
  }

  public void setPassword(String password) {
    this.password = password;
  }

  public void setRole(UserRoleType role) {
    this.role = role;
  }

  public void setStatus(UserStatus status) {
    this.status = status;
  }
}
