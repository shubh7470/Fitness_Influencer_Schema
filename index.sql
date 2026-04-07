user_Registration [icon: user, color: blue] {
  id serial pk
  trainer_ID int fk
  firstName varchar(25) not null
  lastName varchar(25) not null
  Mobile char(15) unique
  Email varchar(100) unique not null
  password varchar(256)
  dob date
  age INT
  gender VARCHAR(10)
  height DECIMAL(5,2)
  weight DECIMAL(5,2)
  fitness_goal VARCHAR(100)
  createdAt timestamp
  updatedAt timestamp
  
}

trainer_Registration [icon: user, color: blue] {
  id serial pk
  firstName varchar(25) not null
  lastName varchar(25) not null
  Mobile char(15) unique
  Email varchar(100) unique not null
  password varchar(256)
  specialization text
  experience int
  bio text
  createdAt timestamp
  updatedAt timestamp
  
}
user_Registration.trainer_ID > trainer_Registration.id

Subscription [icon: home] {
  id serial pk
  client_ID int fk
  plan_id int fk
  price int
  startedAt date
  endedAt date
  status enum
  createdAt timestamp
  updatedAt timestamp
}
user_Registration.id < Subscription.client_ID

fitnessPlans [icon: folder] {
  id serail pk
  trainer_ID int fk
  title varchar(100)
  description text
  goal varchar(100)
  duration int 
  createdAt timestamp
  updatedAt timestamp
}
trainer_Registration.id < fitnessPlans.trainer_ID
user_Registration.id < fitnessPlans.id

Progress_tracking{
  id serail pk
  client_ID int fk
  startedAt date
  current_date date
  weight DECIMAL
  body_fat DECIMAL
  workout_complete boolean
  createdAt timestamp
  updatedAt timestamp
}
user_Registration.id - Progress_tracking.client_ID

Schedule_consultation{
  id serial pk
  client_ID int fk
  trainer_ID int fk
  date date
  time time
  mode enum
  status enum
  createdAt timestamp
  updatedAt timestamp

}
user_Registration.id <> Schedule_consultation.client_ID

trainer_Registration.id <> Schedule_consultation.trainer_ID


payment{
  id serail pk
  client_ID int fk
  Subscription int fk
  price int
  methods varchar(100)
  status  enum
  transactionID   varchar(100)

  createdAt timestamp
  updatedAt timestamp
}
user_Registration.id < payment.client_ID

