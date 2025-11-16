-- Fitness club management

CREATE Table if NOT EXISTS visitors (
    id SERIAL PRIMARY KEY,
    visitor_name VARCHAR(100),
    visitor_surrname VARCHAR(100),
    birth_date DATE,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE Table if NOT EXISTS trainers (
    id SERIAL PRIMARY KEY,
    trainer_name VARCHAR(100),
    trainer_surrname VARCHAR(100),
    birth_date DATE,
    qualification VARCHAR(255),

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE Table if NOT EXISTS programs (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    amount_per_week INT,
    hours_per_session INT,

    program_type VARCHAR(20) NOT NULL,
    difficulty VARCHAR(20) NOT NULL,

    CHECK (program_type IN ('group', 'individual')),
    CHECK (difficulty IN ('hard', 'begin', 'medium')),

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE Table if NOT EXISTS training_sessions (
    id SERIAL PRIMARY KEY,
    program_id INT,
    trainer_id INT,
    training_time TIMESTAMP, 

    FOREIGN KEY (program_id) REFERENCES programs(id),
    FOREIGN KEY (trainer_id) REFERENCES trainers(id),
    
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE Table if NOT EXISTS enrollments (
    id SERIAL PRIMARY KEY,
    member_id INT,
    program_id INT,
    registration_date DATE,

    FOREIGN KEY (program_id) REFERENCES programs(id),
    FOREIGN KEY (member_id) REFERENCES visitors(id),

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


CREATE Table if NOT EXISTS payments (
    id SERIAL PRIMARY KEY,
    card_number VARCHAR(255),
    member_id INT,

    payment_status VARCHAR(255),
    CHECK (payment_status IN ('pending','paid','rejected','error')),

    FOREIGN KEY (member_id) REFERENCES visitors(id),

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE Table if NOT EXISTS attendances (
    id SERIAL PRIMARY KEY,
    member_id INT,
    session_id INT,
    visited BOOLEAN,

    FOREIGN KEY (member_id) REFERENCES visitors(id),
    FOREIGN KEY (session_id) REFERENCES training_sessions(id),

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE Table if NOT EXISTS payments_enrollments (
    id SERIAL PRIMARY KEY,
    payment_id INT,
    enrollment_id INT,

    FOREIGN KEY (payment_id) REFERENCES payments(id),
    FOREIGN KEY (enrollment_id) REFERENCES enrollments(id),

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE Table if NOT EXISTS visitors_abonements (
    id SERIAL PRIMARY KEY,
    visitor_id INT,
    payment_id INT,
    due_to DATE,

    FOREIGN KEY (visitor_id) REFERENCES visitors(id),
    FOREIGN KEY (payment_id) REFERENCES payments(id),

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);