FROM nginx:stable-alpine

# Remove a configuração default e copia a sua
RUN rm /etc/nginx/conf.d/default.conf
RUN rm -rf /usr/share/nginx/html/
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Copia toda a pasta static para o HTML root
COPY . /usr/share/nginx/html/

# Expõe a porta 80
EXPOSE 80

# Comando padrão (já configurado pelo image do nginx)
CMD ["nginx", "-g", "daemon off;"]
