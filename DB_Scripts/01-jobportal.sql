DROP DATABASE IF EXISTS jobportal;DROP DATABASE  IF EXISTS `jobportal`;

CREATE DATABASE jobportal;CREATE DATABASE `jobportal`;

\c jobportal;USE `jobportal`;



CREATE TABLE users_type (CREATE TABLE `users_type` (

  user_type_id SERIAL PRIMARY KEY,  `user_type_id` int NOT NULL AUTO_INCREMENT,

  user_type_name VARCHAR(255) DEFAULT NULL  `user_type_name` varchar(255) DEFAULT NULL,

);  PRIMARY KEY (`user_type_id`)

) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

INSERT INTO users_type VALUES (1,'Recruiter'),(2,'Job Seeker');

INSERT INTO `users_type` VALUES (1,'Recruiter'),(2,'Job Seeker');



CREATE TABLE users (

  user_id SERIAL PRIMARY KEY,CREATE TABLE `users` (

  email VARCHAR(255) DEFAULT NULL,  `user_id` int NOT NULL AUTO_INCREMENT,

  is_active BOOLEAN DEFAULT NULL,  `email` varchar(255) DEFAULT NULL,

  password VARCHAR(255) DEFAULT NULL,  `is_active` bit(1) DEFAULT NULL,

  registration_date TIMESTAMP DEFAULT NULL,  `password` varchar(255) DEFAULT NULL,

  user_type_id INT DEFAULT NULL,  `registration_date` datetime(6) DEFAULT NULL,

  CONSTRAINT UK_6dotkott2kjsp8vw4d0m25fb7 UNIQUE (email),  `user_type_id` int DEFAULT NULL,

  CONSTRAINT FK5snet2ikvi03wd4rabd40ckdl FOREIGN KEY (user_type_id) REFERENCES users_type (user_type_id)  PRIMARY KEY (`user_id`),

);  UNIQUE KEY `UK_6dotkott2kjsp8vw4d0m25fb7` (`email`),

  KEY `FK5snet2ikvi03wd4rabd40ckdl` (`user_type_id`),

  CONSTRAINT `FK5snet2ikvi03wd4rabd40ckdl` FOREIGN KEY (`user_type_id`) REFERENCES `users_type` (`user_type_id`)

CREATE TABLE job_company () ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

  id SERIAL PRIMARY KEY,

  logo VARCHAR(255) DEFAULT NULL,

  name VARCHAR(255) DEFAULT NULLCREATE TABLE `job_company` (

);  `id` int NOT NULL AUTO_INCREMENT,

  `logo` varchar(255) DEFAULT NULL,

  `name` varchar(255) DEFAULT NULL,

CREATE TABLE job_location (  PRIMARY KEY (`id`)

  id SERIAL PRIMARY KEY,) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

  city VARCHAR(255) DEFAULT NULL,

  country VARCHAR(255) DEFAULT NULL,

  state VARCHAR(255) DEFAULT NULLCREATE TABLE `job_location` (

);  `id` int NOT NULL AUTO_INCREMENT,

  `city` varchar(255) DEFAULT NULL,

  `country` varchar(255) DEFAULT NULL,

CREATE TABLE job_seeker_profile (  `state` varchar(255) DEFAULT NULL,

  user_account_id INT PRIMARY KEY,  PRIMARY KEY (`id`)

  city VARCHAR(255) DEFAULT NULL,) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

  country VARCHAR(255) DEFAULT NULL,

  employment_type VARCHAR(255) DEFAULT NULL,

  first_name VARCHAR(255) DEFAULT NULL,CREATE TABLE `job_seeker_profile` (

  last_name VARCHAR(255) DEFAULT NULL,  `user_account_id` int NOT NULL,

  profile_photo VARCHAR(255) DEFAULT NULL,  `city` varchar(255) DEFAULT NULL,

  resume VARCHAR(255) DEFAULT NULL,  `country` varchar(255) DEFAULT NULL,

  state VARCHAR(255) DEFAULT NULL,  `employment_type` varchar(255) DEFAULT NULL,

  work_authorization VARCHAR(255) DEFAULT NULL,  `first_name` varchar(255) DEFAULT NULL,

  CONSTRAINT FKohp1poe14xlw56yxbwu2tpdm7 FOREIGN KEY (user_account_id) REFERENCES users (user_id)  `last_name` varchar(255) DEFAULT NULL,

);  `profile_photo` varchar(255) DEFAULT NULL,

  `resume` varchar(255) DEFAULT NULL,

  `state` varchar(255) DEFAULT NULL,

CREATE TABLE recruiter_profile (  `work_authorization` varchar(255) DEFAULT NULL,

  user_account_id INT PRIMARY KEY,  PRIMARY KEY (`user_account_id`),

  city VARCHAR(255) DEFAULT NULL,  CONSTRAINT `FKohp1poe14xlw56yxbwu2tpdm7` FOREIGN KEY (`user_account_id`) REFERENCES `users` (`user_id`)

  company VARCHAR(255) DEFAULT NULL,) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

  country VARCHAR(255) DEFAULT NULL,

  first_name VARCHAR(255) DEFAULT NULL,

  last_name VARCHAR(255) DEFAULT NULL,CREATE TABLE `recruiter_profile` (

  profile_photo VARCHAR(64) DEFAULT NULL,  `user_account_id` int NOT NULL,

  state VARCHAR(255) DEFAULT NULL,  `city` varchar(255) DEFAULT NULL,

  CONSTRAINT FK42q4eb7jw1bvw3oy83vc05ft6 FOREIGN KEY (user_account_id) REFERENCES users (user_id)  `company` varchar(255) DEFAULT NULL,

);  `country` varchar(255) DEFAULT NULL,

  `first_name` varchar(255) DEFAULT NULL,

  `last_name` varchar(255) DEFAULT NULL,

CREATE TABLE job_post_activity (  `profile_photo` varchar(64) DEFAULT NULL,

  job_post_id SERIAL PRIMARY KEY,  `state` varchar(255) DEFAULT NULL,

  description_of_job VARCHAR(10000) DEFAULT NULL,  PRIMARY KEY (`user_account_id`),

  job_title VARCHAR(255) DEFAULT NULL,  CONSTRAINT `FK42q4eb7jw1bvw3oy83vc05ft6` FOREIGN KEY (`user_account_id`) REFERENCES `users` (`user_id`)

  job_type VARCHAR(255) DEFAULT NULL,) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

  posted_date TIMESTAMP DEFAULT NULL,

  remote VARCHAR(255) DEFAULT NULL,

  salary VARCHAR(255) DEFAULT NULL,CREATE TABLE `job_post_activity` (

  job_company_id INT DEFAULT NULL,  `job_post_id` int NOT NULL AUTO_INCREMENT,

  job_location_id INT DEFAULT NULL,  `description_of_job` varchar(10000) DEFAULT NULL,

  posted_by_id INT DEFAULT NULL,  `job_title` varchar(255) DEFAULT NULL,

  CONSTRAINT FKpjpv059hollr4tk92ms09s6is FOREIGN KEY (job_company_id) REFERENCES job_company (id),  `job_type` varchar(255) DEFAULT NULL,

  CONSTRAINT FK44003mnvj29aiijhsc6ftsgxe FOREIGN KEY (job_location_id) REFERENCES job_location (id),  `posted_date` datetime(6) DEFAULT NULL,

  CONSTRAINT FK62yqqbypsq2ik34ngtlw4m9k3 FOREIGN KEY (posted_by_id) REFERENCES users (user_id)  `remote` varchar(255) DEFAULT NULL,

);  `salary` varchar(255) DEFAULT NULL,

  `job_company_id` int DEFAULT NULL,

  `job_location_id` int DEFAULT NULL,

CREATE TABLE job_seeker_save (  `posted_by_id` int DEFAULT NULL,

  id SERIAL PRIMARY KEY,  PRIMARY KEY (`job_post_id`),

  job INT DEFAULT NULL,  KEY `FKpjpv059hollr4tk92ms09s6is` (`job_company_id`),

  user_id INT DEFAULT NULL,  KEY `FK44003mnvj29aiijhsc6ftsgxe` (`job_location_id`),

  CONSTRAINT UK1vn1w4dxfiavb5q2gu1n0whxo UNIQUE (user_id, job),  KEY `FK62yqqbypsq2ik34ngtlw4m9k3` (`posted_by_id`),

  CONSTRAINT FK96dyvgd8hmdohqsfdpvyl89mg FOREIGN KEY (user_id) REFERENCES job_seeker_profile (user_account_id),  CONSTRAINT `FK44003mnvj29aiijhsc6ftsgxe` FOREIGN KEY (`job_location_id`) REFERENCES `job_location` (`id`),

  CONSTRAINT FKpb44x040gkdltxqy9m7jmvvf3 FOREIGN KEY (job) REFERENCES job_post_activity (job_post_id)  CONSTRAINT `FK62yqqbypsq2ik34ngtlw4m9k3` FOREIGN KEY (`posted_by_id`) REFERENCES `users` (`user_id`),

);  CONSTRAINT `FKpjpv059hollr4tk92ms09s6is` FOREIGN KEY (`job_company_id`) REFERENCES `job_company` (`id`)

) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;



CREATE TABLE job_seeker_apply (

  id SERIAL PRIMARY KEY,CREATE TABLE `job_seeker_save` (

  apply_date TIMESTAMP DEFAULT NULL,  `id` int NOT NULL AUTO_INCREMENT,

  cover_letter VARCHAR(255) DEFAULT NULL,  `job` int DEFAULT NULL,

  job INT DEFAULT NULL,  `user_id` int DEFAULT NULL,

  user_id INT DEFAULT NULL,  PRIMARY KEY (`id`),

  CONSTRAINT UK8v6qok40anljlhpkc486nsdmu UNIQUE (user_id, job),  UNIQUE KEY `UK1vn1w4dxfiavb5q2gu1n0whxo` (`user_id`,`job`),

  CONSTRAINT FKmfhx9q4uclbb74vm49lv9dmf4 FOREIGN KEY (job) REFERENCES job_post_activity (job_post_id),  KEY `FKpb44x040gkdltxqy9m7jmvvf3` (`job`),

  CONSTRAINT FKs9fftlyxws2ak05q053vi57qv FOREIGN KEY (user_id) REFERENCES job_seeker_profile (user_account_id)  CONSTRAINT `FK96dyvgd8hmdohqsfdpvyl89mg` FOREIGN KEY (`user_id`) REFERENCES `job_seeker_profile` (`user_account_id`),

);  CONSTRAINT `FKpb44x040gkdltxqy9m7jmvvf3` FOREIGN KEY (`job`) REFERENCES `job_post_activity` (`job_post_id`)

) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;



CREATE TABLE skills (

  id SERIAL PRIMARY KEY,CREATE TABLE `job_seeker_apply` (

  experience_level VARCHAR(255) DEFAULT NULL,  `id` int NOT NULL AUTO_INCREMENT,

  name VARCHAR(255) DEFAULT NULL,  `apply_date` datetime(6) DEFAULT NULL,

  years_of_experience VARCHAR(255) DEFAULT NULL,  `cover_letter` varchar(255) DEFAULT NULL,

  job_seeker_profile INT DEFAULT NULL,  `job` int DEFAULT NULL,

  CONSTRAINT FKsjdksau8sat30c00aqh5xf2wh FOREIGN KEY (job_seeker_profile) REFERENCES job_seeker_profile (user_account_id)  `user_id` int DEFAULT NULL,

);  PRIMARY KEY (`id`),

  UNIQUE KEY `UK8v6qok40anljlhpkc486nsdmu` (`user_id`,`job`),
  KEY `FKmfhx9q4uclbb74vm49lv9dmf4` (`job`),
  CONSTRAINT `FKmfhx9q4uclbb74vm49lv9dmf4` FOREIGN KEY (`job`) REFERENCES `job_post_activity` (`job_post_id`),
  CONSTRAINT `FKs9fftlyxws2ak05q053vi57qv` FOREIGN KEY (`user_id`) REFERENCES `job_seeker_profile` (`user_account_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


CREATE TABLE `skills` (
  `id` int NOT NULL AUTO_INCREMENT,
  `experience_level` varchar(255) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `years_of_experience` varchar(255) DEFAULT NULL,
  `job_seeker_profile` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FKsjdksau8sat30c00aqh5xf2wh` (`job_seeker_profile`),
  CONSTRAINT `FKsjdksau8sat30c00aqh5xf2wh` FOREIGN KEY (`job_seeker_profile`) REFERENCES `job_seeker_profile` (`user_account_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;