FROM ruby:3.1

# Install OS dependencies
RUN apt-get update -qq && apt-get install -y \
  nodejs \
  yarn \
  sqlite3 \
  libsqlite3-dev

# Set working directory
WORKDIR /app

# Install gems
COPY Gemfile Gemfile.lock ./
RUN bundle install

# Copy application code
COPY . .

ENV DISABLE_SPRING=1


# Expose Rails port
EXPOSE 3000

# Start Rails server
CMD ["bin/rails", "server", "-b", "0.0.0.0"]
