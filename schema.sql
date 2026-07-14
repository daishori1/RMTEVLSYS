CREATE DATABASE connectiontest;


CREATE TABLE surveys 
(survey_id SERIAL PRIMARY KEY , name VARCHAR(50) NOT NULL , 
email VARCHAR(50) UNIQUE NOT NULL ,gender VARCHAR(50) NOT NULL,phone VARCHAR(30) NOT NULL, 
country VARCHAR (50) NOT NULL , created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW());

CREATE TABLE computer_test 
(test_id SERIAL PRIMARY KEY, candidate_id INTEGER NOT NULL REFERENCES  surveys(survey_id) ON DELETE CASCADE ,
 status VARCHAR(30) CHECK(status IN('PASS','FAIL','PENDING'))NOT NULL , 
 app_version VARCHAR(100), created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(), completed_at TIMESTAMP WITH TIME ZONE ); 

CREATE TABLE net_test 
(test_id SERIAL PRIMARY KEY, computer_id INTEGER NOT NULL REFERENCES computer_test(test_id) ON DELETE CASCADE, 
isp VARCHAR(100), public_ip INET, upload NUMERIC,
ping NUMERIC ,latency NUMERIC,jitter NUMERIC, packet_loss NUMERIC , 
created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW());


CREATE TABLE dns_test 
(test_id SERIAL PRIMARY KEY ,computer_id INTEGER NOT NULL REFERENCES computer_test(test_id) ON DELETE CASCADE,
google VARCHAR(50) , 
cloudflare VARCHAR(50), convoso VARCHAR(50), readymode VARCHAR(50), 
trackdrive  VARCHAR(50), dialedin VARCHAR(50), created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW());

CREATE TABLE hardware_test
(id_test serial primary key, computer_id INTEGER NOT NULL  REFERENCES computer_test(test_id) ON DELETE CASCADE ,
os  VARCHAR(100), cpu VARCHAR(150) , ram INTEGER  , space_disk_gb NUMERIC ,
monitors INTEGER ,camera BOOLEAN ,headset BOOLEAN, computer_name VARCHAR(70),created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW());  