CREATE TABLE `User`(
  account_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  login_id VARCHAR(255) NOT NULL UNIQUE,
  password VARCHAR(255) NOT NULL,
  email VARCHAR(255) NOT NULL UNIQUE,
  name VARCHAR(50) NOT NULL,
  role VARCHAR(20) NOT NULL CHECK (role IN ('ADMIN','PARTNER','USER')),
  status VARCHAR(20) NOT NULL CHECK (status IN ('ACTIVE','SUSPENDED','DELETED'))
  created_at TIMESTAMP NOT NULL DEFAULT now(),
  updated_at TIMESTAMP NOT NULL DEFAULT now()
);

CREATE TABLE Sense(
  sense_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  sense_name VARCHAR(20) NOT NULL
);

CREATE TravelPackage(
  package_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  title VARCHAR(255) NOT NULL,
  description TEXT NOT NULL,
  agency_id BIGINT NOT NULL,
  price DECIMAL(10,2) NOT NULL,
  location VARCHAR(255) NOT NULL,
  start_date TIMESTAMP NOT NULL,
  end_date TIMESTAMP NOT NULL,
  thumbnail_url TEXT NOT NULL, --- 여행 썸네일
  detail_image_url TEXT NOT NULL, -- 여행 상세 내용을 보여주는 이미지 URL

  --- /// agency 삭제 시, agency에 속한 패키지 여행 삭제
  CONSTRAINT fk_agency FOREIGN KEY (agency_id) REFERENCES Agency(agency_id) ON DELETE CASCADE
);

CREATE PackageSense(
  package_id BIGINT NOT NULL,
  sense_id INT NOT NULL,

  PRIMARY KEY (package_id,sense_id),

--  /// 왜래키 설정 : 실제 여행 상품이 삭제되면 연결 데이터도 삭제됨
  CONSTRAINT fk_package FOREIGN KEY (package_id) REFERENCES TravelPackage(package_id) ON DELETE CASCADE,

--  /// 왜래키 설정 : 감각 카테고리가 삭제되면 연결 데이터도 삭제함
  CONSTRAINT fk_sense FOREIGN KEY (sense_id) REFERENCES Sense(sense_id) ON DELETE CASCADE
);

CREATE TABLE Agency(
  agency_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  agency_name VARCHAR(100) NOT NULL,
  contact_number VARCHAR(20),  -- 대표 연락처
  email VARCHAR(100) UNIQUE,
  business_number VARCHAR(20),  -- 사업자 등록 번호
  description TEXT,             -- 여행사 소개
  created_at TIMESTAMP DEFAULT NOW()  -- 입점 일자
)


