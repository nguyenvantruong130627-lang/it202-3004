create database CineMagic;
use CineMagic;

create table movies(
	movies_id int primary key auto_increment,
    title char(50) not null,
    duration_minutes int not null,
    age_restriction enum('0', '13', '16', '18') default (0)
    
);
create table rooms(
	rooms_id int primary key auto_increment,
    name_rooms char(50) not null,
    max_seats int not null,
    status enum('active', 'maintenance') default ('active')
    
);

create table showtimes(
	showtime_id int primary key auto_increment,
    rooms_id int ,
    movies_id int, 
    show_time int not null,
    ticket_price decimal(18,2) not null check(ticket_price > 0),
    foreign key (rooms_id) references rooms(rooms_id),
    foreign key (movies_id) references movies(movies_id)
);



create table bookings(
	bookings_id int primary key auto_increment,
    showtime_id int ,
    customer_name char(255),
    phone char(10),
    booking_date datetime default (CURRENT_TIME),
    foreign key (showtime_id) references showtimes(showtime_id)
);

