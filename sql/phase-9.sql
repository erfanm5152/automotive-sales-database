create user john_doe with password :'portfolio_reader_password';

revoke insert , update on all tables in schema public from john_doe;

grant connect on database irankhodro to john_doe;

grant usage on schema public to john_doe;

grant select on all tables in schema public to john_doe;