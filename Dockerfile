#Use golang image to compile the code
FROM --platform=$BUILDPLATFORM golang:1.23-alpine AS builder

#Set working dir
WORKDIR /app1

#Copy dependencies 
COPY go.mod go.sum ./
RUN go mod download

COPY . .

#Compile app
RUN CGO_ENABLED=0 GOOS=linux GOARCH=arm64 go build -o bootstrap ./cmd/proxy/main.go

FROM public.ecr.aws/lambda/provided:al2023

#Copy compiled file 
COPY --from=builder /app1/bootstrap /var/runtime/bootstrap

#Execution
CMD ["bootstrap"]
