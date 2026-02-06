package com.espe.test.main;

import com.espe.test.dao.BookDAO;
import com.espe.test.model.Book;
import com.espe.test.utils.Db;

import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class main {
    public static void main(String[] args){
        System.out.println("Hola Mundo");
        try {
            Connection con = Db.getConnection();
            if(con!=null){
                System.out.println("Conexion realizada con exito");
            }else{
                System.out.println("Fallo la conexión");
            }

        }catch (SQLException e){
            throw new RuntimeException(e);
        }
        BookDAO bookDAO = new BookDAO();
        List<Book> books = bookDAO.findAll();
        for (Book b : books){
            System.out.println(b.getPrice());
        }

        System.out.println("Busqueda por id");
        Book book = bookDAO.findById(2);
        System.out.println(book.getAuthor());
        System.out.println("/-------------/");

        Book book1 = new Book();
        book1.setTitle("libro 5");
        book1.setAuthor("Autor 5");
        book1.setPrice(new BigDecimal("5.0"))   ;
        System.out.println("Libro nuevo" + bookDAO.create(book));
        System.out.println("/-------------/");
    }
}